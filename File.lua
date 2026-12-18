--[[
    Player Tween Teleport - Fluent UI
    Module layout:
      1. Config          - tham số cấu hình
      2. Utils           - hàm tiện ích dùng chung
      3. Controller      - Tween di chuyển + STOP (không phụ thuộc UI)
      4. PlayerList      - danh sách người chơi, tự cập nhật
      5. UI              - cửa sổ Fluent
      6. FloatingControls- nút nổi TOGGLE UI / STOP TWEEN
      7. Bootstrap       - kết nối sự kiện, dọn dẹp, chạy lại an toàn
]]

------------------------------------------------------------------
-- 0. Chạy lại an toàn: dọn bản cũ nếu script được execute lần nữa
------------------------------------------------------------------
local env = (getgenv and getgenv()) or _G
if env.__PTT_DESTROY then
    pcall(env.__PTT_DESTROY)
end

local Players      = game:GetService("Players")
local RunService   = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CoreGui      = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer

------------------------------------------------------------------
-- 1. Config
------------------------------------------------------------------
local Config = {
    FluentUrl         = "https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua",
    DefaultSpeed      = 120,                 -- studs/giây
    MinSpeed          = 20,
    MaxSpeed          = 600,
    Offset            = Vector3.new(2, 1, 2),-- vị trí đến so với mục tiêu (world space, tránh đè lên mục tiêu)
    ArriveDistance    = 4,                   -- coi là đã đến khi cách mục tiêu <= giá trị này
    RetargetDistance  = 6,                   -- mục tiêu lệch quá mức này thì tạo lại Tween
    RetargetInterval  = 0.15,                -- tối thiểu giữa 2 lần tạo lại Tween (giây)
    TargetLostTimeout = 5,                   -- chờ mục tiêu respawn tối đa (giây)
}

------------------------------------------------------------------
-- 2. Utils
------------------------------------------------------------------
local Connections = {} -- kết nối toàn cục của script, dọn khi Destroy

local function track(conn)
    table.insert(Connections, conn)
    return conn
end

local function getRoot(char)
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function getHumanoid(char)
    return char and char:FindFirstChildOfClass("Humanoid")
end

local function isAlive(char)
    local hum, root = getHumanoid(char), getRoot(char)
    return hum ~= nil and root ~= nil and hum.Health > 0 and root.Parent ~= nil
end

------------------------------------------------------------------
-- Tải Fluent
------------------------------------------------------------------
local okLoad, Fluent = pcall(function()
    return loadstring(game:HttpGet(Config.FluentUrl))()
end)
if not okLoad or type(Fluent) ~= "table" then
    warn("[PTT] Không tải được Fluent UI: " .. tostring(Fluent))
    return
end

local function notify(content, duration)
    pcall(function()
        Fluent:Notify({
            Title    = "Player Tween Teleport",
            Content  = content,
            Duration = duration or 4,
        })
    end)
end

------------------------------------------------------------------
-- 3. Controller (Tween + Stop)
------------------------------------------------------------------
local Controller = {
    Busy   = false,
    Token  = 0,        -- tăng mỗi lần Start/Stop; callback cũ tự vô hiệu
    Target = nil,      -- Player đang đuổi theo
    Tween  = nil,
    TweenConn = nil,
    StepConn  = nil,
    Saved  = nil,      -- trạng thái gốc để khôi phục
    OnStatus = nil,    -- callback(text) cập nhật UI
}

local function setStatus(text)
    if Controller.OnStatus then
        pcall(Controller.OnStatus, text)
    end
end

local function cancelTween()
    if Controller.TweenConn then
        pcall(function() Controller.TweenConn:Disconnect() end)
        Controller.TweenConn = nil
    end
    if Controller.Tween then
        local tw = Controller.Tween
        Controller.Tween = nil
        pcall(function() tw:Cancel() end)
        pcall(function() tw:Destroy() end)
    end
end

-- Dừng mọi thứ. Mỗi bước được pcall riêng nên Stop luôn hoạt động.
function Controller.Stop(reason, success)
    local wasBusy = Controller.Busy

    Controller.Token = Controller.Token + 1 -- vô hiệu hóa mọi callback đang chờ
    pcall(cancelTween)

    if Controller.StepConn then
        pcall(function() Controller.StepConn:Disconnect() end)
        Controller.StepConn = nil
    end

    local saved = Controller.Saved
    Controller.Saved = nil
    if saved then
        pcall(function()
            if saved.root and saved.root.Parent then
                saved.root.Anchored = saved.anchored
                saved.root.AssemblyLinearVelocity  = Vector3.zero
                saved.root.AssemblyAngularVelocity = Vector3.zero
            end
        end)
        pcall(function()
            if saved.hum and saved.hum.Parent then
                saved.hum.PlatformStand = saved.platformStand
            end
        end)
    end

    Controller.Busy   = false
    Controller.Target = nil

    if wasBusy then
        local text = reason or "Đã dừng Tween."
        setStatus(success and ("✔ " .. text) or ("■ " .. text))
        notify(text, 3)
    else
        setStatus("Sẵn sàng.")
        if reason then notify(reason, 3) end
    end
end

-- Bắt đầu di chuyển. Trả về true, hoặc false + lý do.
function Controller.Start(targetPlayer, speed)
    if Controller.Busy then
        return false, "Đang có Tween chạy. Nhấn STOP TWEEN trước."
    end
    if not targetPlayer or targetPlayer.Parent ~= Players then
        return false, "Người chơi đã rời server."
    end

    local char = LocalPlayer.Character
    if not isAlive(char) then
        return false, "Nhân vật của bạn chưa sẵn sàng."
    end
    if not isAlive(targetPlayer.Character) then
        return false, "Nhân vật của mục tiêu chưa sẵn sàng."
    end

    local root = getRoot(char)
    local hum  = getHumanoid(char)
    speed = math.clamp(tonumber(speed) or Config.DefaultSpeed, Config.MinSpeed, Config.MaxSpeed)

    Controller.Busy   = true
    Controller.Target = targetPlayer
    Controller.Token  = Controller.Token + 1
    local token = Controller.Token

    Controller.Saved = {
        root = root, hum = hum,
        anchored = root.Anchored,
        platformStand = hum.PlatformStand,
    }

    -- Neo root để vật lý không gây giật/rung trong lúc Tween
    root.AssemblyLinearVelocity  = Vector3.zero
    root.AssemblyAngularVelocity = Vector3.zero
    root.Anchored = true
    hum.PlatformStand = true

    local goalPos
    local lastLaunch = 0
    local missingSince

    local function launch(destPos)
        cancelTween()
        goalPos = destPos
        lastLaunch = os.clock()

        local dist = (destPos - root.Position).Magnitude
        local duration = math.max(dist / speed, 0.03)
        local info = TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
        local tw = TweenService:Create(root, info, {
            CFrame = CFrame.new(destPos) * root.CFrame.Rotation,
        })

        Controller.Tween = tw
        Controller.TweenConn = tw.Completed:Connect(function()
            if token ~= Controller.Token then return end
            -- Tween xong: để vòng Heartbeat quyết định (đến nơi hay đuổi tiếp)
            cancelTween()
        end)
        tw:Play()
    end

    local function step()
        if token ~= Controller.Token then return end

        -- Kiểm tra nhân vật của mình
        local curChar = LocalPlayer.Character
        if curChar ~= char or not isAlive(char) or root.Parent == nil then
            Controller.Stop("Nhân vật bị reset, đã hủy Tween.")
            return
        end

        -- Kiểm tra mục tiêu
        local target = Controller.Target
        if not target or target.Parent ~= Players then
            Controller.Stop("Mục tiêu đã rời server, đã hủy Tween.")
            return
        end

        local tRoot = getRoot(target.Character)
        if not tRoot or not tRoot.Parent then
            -- Mục tiêu đang respawn: giữ yên và chờ
            cancelTween()
            missingSince = missingSince or os.clock()
            if os.clock() - missingSince > Config.TargetLostTimeout then
                Controller.Stop("Mục tiêu không xuất hiện lại, đã hủy Tween.")
            else
                setStatus("Chờ mục tiêu respawn...")
            end
            return
        end
        missingSince = nil

        local dest = tRoot.Position + Config.Offset
        local dist = (dest - root.Position).Magnitude

        if not Controller.Tween then
            if dist <= Config.ArriveDistance then
                Controller.Stop("Đã đến vị trí của " .. target.Name .. ".", true)
            else
                launch(dest) -- Tween đã xong nhưng mục tiêu đã đi chỗ khác
            end
        else
            -- Tween đang chạy: chỉ tạo lại khi mục tiêu lệch đủ xa (tránh chồng/giật)
            if (dest - goalPos).Magnitude > Config.RetargetDistance
                and os.clock() - lastLaunch >= Config.RetargetInterval then
                launch(dest)
            end
            setStatus(string.format("Đang di chuyển tới %s (%d studs)", target.Name, math.floor(dist)))
        end
    end

    Controller.StepConn = RunService.Heartbeat:Connect(function()
        local ok, err = pcall(step)
        if not ok and token == Controller.Token then
            Controller.Stop("Lỗi: " .. tostring(err))
        end
    end)

    -- Khởi động Tween đầu tiên
    local ok, err = pcall(function()
        launch(getRoot(targetPlayer.Character).Position + Config.Offset)
    end)
    if not ok then
        Controller.Stop("Không thể khởi động Tween: " .. tostring(err))
        return false, "Không thể khởi động Tween."
    end

    setStatus("Đang di chuyển tới " .. targetPlayer.Name)
    return true
end

------------------------------------------------------------------
-- 4. PlayerList
------------------------------------------------------------------
local PlayerList = {
    Dropdown       = nil,
    Map            = {},   -- label -> Player
    SelectedUserId = nil,
    Pending        = false,
    OnCount        = nil,
}

local function labelFor(p)
    if p.DisplayName ~= p.Name then
        return string.format("%s (@%s)", p.DisplayName, p.Name)
    end
    return p.Name
end

function PlayerList.Build()
    local labels, map = {}, {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            local l = labelFor(p)
            map[l] = p
            table.insert(labels, l)
        end
    end
    table.sort(labels, function(a, b) return a:lower() < b:lower() end)
    return labels, map
end

function PlayerList.GetSelected()
    if not PlayerList.SelectedUserId then return nil end
    local p = Players:GetPlayerByUserId(PlayerList.SelectedUserId)
    if p and p.Parent == Players then return p end
    return nil
end

function PlayerList.Refresh()
    local dd = PlayerList.Dropdown
    if not dd then return end

    local labels, map = PlayerList.Build()
    PlayerList.Map = map

    local keepLabel
    if PlayerList.SelectedUserId then
        for l, p in pairs(map) do
            if p.UserId == PlayerList.SelectedUserId then keepLabel = l break end
        end
    end

    pcall(function() dd:SetValues(labels) end)
    if keepLabel then
        pcall(function() dd:SetValue(keepLabel) end)
    else
        PlayerList.SelectedUserId = nil
        pcall(function() dd:SetValue(nil) end)
    end

    if PlayerList.OnCount then
        pcall(PlayerList.OnCount, #labels)
    end
end

-- Gộp nhiều sự kiện join/leave liên tiếp thành một lần làm mới, không treo UI
function PlayerList.Schedule()
    if PlayerList.Pending then return end
    PlayerList.Pending = true
    task.delay(0.2, function()
        PlayerList.Pending = false
        pcall(PlayerList.Refresh)
    end)
end

function PlayerList.OnSelect(label)
    local p = label and PlayerList.Map[label]
    PlayerList.SelectedUserId = p and p.UserId or nil
end

------------------------------------------------------------------
-- 5. UI (Fluent)
------------------------------------------------------------------
local speedValue = Config.DefaultSpeed

local Window = Fluent:CreateWindow({
    Title       = "Player Tween Teleport",
    SubTitle    = "Fluent UI",
    TabWidth    = 140,
    Size        = UDim2.fromOffset(500, 400),
    Acrylic     = false,
    Theme       = "Dark",
    MinimizeKey = Enum.KeyCode.RightControl,
})

local Tab = Window:AddTab({ Title = "Teleport", Icon = "" })

local StatusParagraph = Tab:AddParagraph({
    Title   = "Trạng thái",
    Content = "Sẵn sàng.",
})

local CountParagraph = Tab:AddParagraph({
    Title   = "Người chơi trong server",
    Content = "0",
})

local function writeParagraph(paragraph, text)
    pcall(function()
        if paragraph.SetDesc then
            paragraph:SetDesc(text)
        elseif paragraph.SetValue then
            paragraph:SetValue(text)
        end
    end)
end

Controller.OnStatus = function(text) writeParagraph(StatusParagraph, text) end
PlayerList.OnCount  = function(n) writeParagraph(CountParagraph, tostring(n) .. " người chơi khác") end

local initialLabels, initialMap = PlayerList.Build()
PlayerList.Map = initialMap

PlayerList.Dropdown = Tab:AddDropdown("PlayerDropdown", {
    Title       = "Chọn người chơi",
    Description = "Tên hiển thị (@tên tài khoản)",
    Values      = initialLabels,
    Multi       = false,
    Default     = nil,
})
PlayerList.Dropdown:OnChanged(function(value)
    PlayerList.OnSelect(value)
end)

Tab:AddButton({
    Title       = "Refresh danh sách",
    Description = "Làm mới danh sách người chơi",
    Callback    = function()
        PlayerList.Refresh()
        notify("Đã làm mới danh sách.", 2)
    end,
})

Tab:AddSlider("TweenSpeed", {
    Title       = "Tốc độ (studs/giây)",
    Description = "Tốc độ không đổi trên toàn đường đi",
    Default     = Config.DefaultSpeed,
    Min         = Config.MinSpeed,
    Max         = Config.MaxSpeed,
    Rounding    = 0,
    Callback    = function(value)
        speedValue = value
    end,
})

Tab:AddButton({
    Title       = "Teleport (Tween)",
    Description = "Di chuyển tới vị trí hiện tại của người được chọn",
    Callback    = function()
        local target = PlayerList.GetSelected()
        if not target then
            notify("Hãy chọn một người chơi còn trong server.")
            return
        end
        local ok, err = Controller.Start(target, speedValue)
        if not ok then notify(err) end
    end,
})

Tab:AddButton({
    Title       = "⛔ STOP TWEEN",
    Description = "Dừng ngay mọi Tween. Không đóng UI, không tắt script.",
    Callback    = function()
        Controller.Stop("Đã dừng Tween.")
    end,
})

Tab:AddButton({
    Title       = "Unload script",
    Description = "Gỡ hoàn toàn script và giao diện",
    Callback    = function()
        if env.__PTT_DESTROY then env.__PTT_DESTROY() end
    end,
})

------------------------------------------------------------------
-- 6. Floating controls (luôn hiển thị, kể cả khi UI đang thu nhỏ)
------------------------------------------------------------------
local ControlGui = Instance.new("ScreenGui")
ControlGui.Name = "PTT_Controls"
ControlGui.ResetOnSpawn = false
ControlGui.DisplayOrder = 999
ControlGui.IgnoreGuiInset = true

do
    local parented = pcall(function()
        ControlGui.Parent = (gethui and gethui()) or CoreGui
    end)
    if not parented or not ControlGui.Parent then
        ControlGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end
end

local Holder = Instance.new("Frame")
Holder.BackgroundTransparency = 1
Holder.Size = UDim2.fromOffset(140, 80)
Holder.Position = UDim2.new(0, 12, 0.5, -40)
Holder.Parent = ControlGui

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 6)
layout.Parent = Holder

local function makeButton(text, color, order, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 36)
    b.BackgroundColor3 = color
    b.BorderSizePixel = 0
    b.AutoButtonColor = true
    b.Text = text
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.LayoutOrder = order
    b.Parent = Holder
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = b
    b.MouseButton1Click:Connect(function() pcall(callback) end)
    return b
end

makeButton("TOGGLE UI", Color3.fromRGB(45, 90, 200), 1, function()
    if Window.Minimize then
        Window:Minimize()
    elseif Fluent.GUI then
        Fluent.GUI.Enabled = not Fluent.GUI.Enabled
    end
end)

makeButton("STOP TWEEN", Color3.fromRGB(200, 40, 40), 2, function()
    Controller.Stop("Đã dừng Tween.")
end)

------------------------------------------------------------------
-- 7. Bootstrap
------------------------------------------------------------------
track(Players.PlayerAdded:Connect(PlayerList.Schedule))

track(Players.PlayerRemoving:Connect(function(p)
    if Controller.Busy and Controller.Target == p then
        Controller.Stop("Mục tiêu đã rời server, đã hủy Tween.")
    end
    PlayerList.Schedule()
end))

track(LocalPlayer.CharacterAdded:Connect(function()
    if Controller.Busy then
        Controller.Stop("Nhân vật respawn, đã hủy Tween.")
    end
end))

local function Destroy()
    pcall(Controller.Stop)
    for _, c in ipairs(Connections) do
        pcall(function() c:Disconnect() end)
    end
    table.clear(Connections)
    pcall(function() Fluent:Destroy() end)
    pcall(function() ControlGui:Destroy() end)
    env.__PTT_DESTROY = nil
end
env.__PTT_DESTROY = Destroy

PlayerList.Refresh()
notify("Đã sẵn sàng. Ctrl phải: ẩn/hiện UI.", 4)
