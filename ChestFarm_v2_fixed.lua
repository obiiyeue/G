-- ================================================================
-- SWITCH HUB | CHEST FARM v2 - ALL SEAS
-- Blox Fruits | Bypass Teleport | Smart Collect
-- FIX: AutoCollect toggle, Slider drag, ESP lifetime, single-chest stutter
-- ================================================================

local Players           = game:GetService("Players")
local Workspace         = game:GetService("Workspace")
local RunService        = game:GetService("RunService")
local TweenService      = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui           = game:GetService("CoreGui")
local UIS               = game:GetService("UserInputService")

local LP   = Players.LocalPlayer
local Mouse = LP:GetMouse()

-- ================================================================
-- STATE
-- ================================================================
local CFG = {
    Enabled         = false,
    AutoCollect     = true,
    ShowESP         = true,
    UseBypass       = true,
    StopOnDrop      = true,
    PauseEvery      = 5,
    PauseDuration   = 3,
    CollectRadius   = 7,
    TeleportDelay   = 0.08,
    ScanInterval    = 1.2,
    ESPColor        = Color3.fromRGB(255, 215, 0),
}

-- Màu UI
local C = {
    BG    = Color3.fromRGB(13,13,13),
    PANEL = Color3.fromRGB(20,20,20),
    ITEM  = Color3.fromRGB(24,24,24),
    RED   = Color3.fromRGB(255,40,40),
    GOLD  = Color3.fromRGB(255,215,0),
    GREEN = Color3.fromRGB(50,200,80),
    TEXT  = Color3.fromRGB(215,215,215),
    DIM   = Color3.fromRGB(120,120,120),
    OFF   = Color3.fromRGB(45,45,45),
    WHITE = Color3.fromRGB(255,255,255),
    BLUE  = Color3.fromRGB(80,140,255),
}

-- ================================================================
-- CHEST DEFINITIONS
-- ================================================================
local CHEST_WHITELIST = {
    "Chest", "chest",
    "GoldChest", "Goldchest",
    "SilverChest", "Silverchest",
    "WoodenChest", "Woodenchest",
    "DiamondChest",
    "Treasure", "treasure",
    "Barrel", "barrel",
    "ChestBlue", "ChestGreen", "ChestRed",
    "ChestPurple", "ChestYellow",
    "SeaChest", "PirateChest",
    "Box", "LootBox",
}

local PRIORITY_FOLDERS = {
    "Map", "Sea", "Islands", "Island",
    "Map2", "Sea2", "HotAndColdIsland", "SnowIsland",
    "Map3", "Sea3", "Elysian",
    "Chests", "Loot", "Items", "Objects",
    "World", "Game",
}

-- ================================================================
-- COLLECTED SET
-- ================================================================
local CollectedPositions = {}
local COLLECT_COOLDOWN   = 300

local function roundPos(v3)
    return math.round(v3.X/2)*2,
           math.round(v3.Y/2)*2,
           math.round(v3.Z/2)*2
end

local function markCollected(pos)
    local x,y,z = roundPos(pos)
    local key = x..","..y..","..z
    CollectedPositions[key] = tick()
end

local function wasCollected(pos)
    local x,y,z = roundPos(pos)
    local key = x..","..y..","..z
    local t = CollectedPositions[key]
    if not t then return false end
    if tick() - t > COLLECT_COOLDOWN then
        CollectedPositions[key] = nil
        return false
    end
    return true
end

-- ================================================================
-- UTILITY
-- ================================================================
local function safe(f, ...) pcall(f, ...) end

local function getChar()
    return LP.Character
end
local function getHRP()
    local c = getChar()
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function dist(pos)
    local h = getHRP()
    return h and (h.Position - pos).Magnitude or math.huge
end

local function tw(obj, t, props)
    TweenService:Create(obj, TweenInfo.new(t, Enum.EasingStyle.Quad), props):Play()
end

local function bypassTP(targetCF)
    local hrp = getHRP()
    if not hrp then return end
    local startCF = hrp.CFrame
    if CFG.UseBypass then
        for i = 1, 4 do
            hrp.CFrame = startCF:Lerp(targetCF, i/4)
            task.wait(CFG.TeleportDelay)
        end
    else
        hrp.CFrame = targetCF
    end
end

-- ================================================================
-- CHEST DETECTION
-- ================================================================
local function isChestName(name)
    local lo = name:lower()
    for _, n in pairs(CHEST_WHITELIST) do
        if lo == n:lower() then return true end
        if lo:find(n:lower(), 1, true) then return true end
    end
    return false
end

local function isChest(obj)
    if not obj then return false end
    if not (obj:IsA("BasePart") or obj:IsA("Model") or obj:IsA("MeshPart")) then
        return false
    end
    return isChestName(obj.Name)
end

local function getChestCFrame(obj)
    local ok, result = pcall(function()
        if obj:IsA("Model") then
            if obj.PrimaryPart then return obj.PrimaryPart.CFrame end
            for _, v in pairs(obj:GetDescendants()) do
                if v:IsA("BasePart") then return v.CFrame end
            end
        elseif obj:IsA("BasePart") or obj:IsA("MeshPart") then
            return obj.CFrame
        end
        return nil
    end)
    return ok and result or nil
end

local function getChestPart(obj)
    local ok, result = pcall(function()
        if obj:IsA("Model") then
            return obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
        end
        return obj
    end)
    return ok and result or nil
end

-- ================================================================
-- SCANNER
-- ================================================================
local ScannedChests = {}
local ScanConnections = {}

local function alreadyScanned(obj)
    for _, d in pairs(ScannedChests) do
        if d.obj == obj then return true end
    end
    return false
end

-- ESP
local function makeESP(obj)
    if not CFG.ShowESP then return nil end
    local part = getChestPart(obj)
    if not part then return nil end
    safe(function()
        for _, v in pairs(part:GetChildren()) do
            if v.Name == "SH_ESP2" then v:Destroy() end
        end
    end)
    local bb = Instance.new("BillboardGui")
    bb.Name = "SH_ESP2"
    bb.Parent = part
    bb.AlwaysOnTop = true
    bb.Size = UDim2.new(0, 90, 0, 36)
    bb.StudsOffset = Vector3.new(0, 3.5, 0)
    local fr = Instance.new("Frame", bb)
    fr.BackgroundColor3 = Color3.fromRGB(10,10,10)
    fr.BackgroundTransparency = 0.28
    fr.Size = UDim2.new(1,0,1,0)
    fr.BorderSizePixel = 0
    local co = Instance.new("UICorner", fr); co.CornerRadius = UDim.new(0,4)
    local nl = Instance.new("TextLabel", fr)
    nl.BackgroundTransparency = 1
    nl.Size = UDim2.new(1,0,0.55,0)
    nl.Text = "💰 " .. obj.Name
    nl.TextColor3 = C.GOLD
    nl.TextSize = 11
    nl.Font = Enum.Font.GothamBold
    nl.TextXAlignment = Enum.TextXAlignment.Center
    local dl = Instance.new("TextLabel", fr)
    dl.Name = "DistL"
    dl.BackgroundTransparency = 1
    dl.Position = UDim2.new(0,0,0.55,0)
    dl.Size = UDim2.new(1,0,0.45,0)
    dl.TextColor3 = C.TEXT
    dl.TextSize = 9
    dl.Font = Enum.Font.Gotham
    dl.TextXAlignment = Enum.TextXAlignment.Center
    dl.Text = "..."
    return bb
end

local function removeESP(data)
    safe(function()
        if data.esp then data.esp:Destroy(); data.esp = nil end
    end)
end

local function addToScan(obj)
    if alreadyScanned(obj) then return end
    local cf = getChestCFrame(obj)
    if not cf then return end
    if wasCollected(cf.Position) then return end
    local esp = makeESP(obj)
    table.insert(ScannedChests, {obj=obj, cf=cf, esp=esp})
end

local function fullScan()
    for _, fname in pairs(PRIORITY_FOLDERS) do
        local folder = Workspace:FindFirstChild(fname, true)
        if folder then
            for _, obj in pairs(folder:GetDescendants()) do
                if isChest(obj) then addToScan(obj) end
            end
        end
    end
    for _, obj in pairs(Workspace:GetDescendants()) do
        if isChest(obj) then addToScan(obj) end
    end
end

local function hookNewDescendants()
    for _, conn in pairs(ScanConnections) do conn:Disconnect() end
    ScanConnections = {}
    local conn = Workspace.DescendantAdded:Connect(function(obj)
        task.wait(0.05)
        if isChest(obj) and CFG.Enabled then
            addToScan(obj)
        end
    end)
    table.insert(ScanConnections, conn)
end

-- FIX: cleanupGone bây giờ cũng xóa ESP khi rương biến mất
local function cleanupGone()
    for i = #ScannedChests, 1, -1 do
        local d = ScannedChests[i]
        local alive = false
        safe(function()
            alive = d.obj and d.obj.Parent ~= nil
        end)
        if not alive then
            removeESP(d)          -- xóa ESP khi rương thực sự biến mất
            table.remove(ScannedChests, i)
        end
    end
end

local function sortDist()
    local hrp = getHRP()
    if not hrp then return end
    table.sort(ScannedChests, function(a, b)
        local pa = getChestCFrame(a.obj)
        local pb = getChestCFrame(b.obj)
        local da = pa and (hrp.Position - pa.Position).Magnitude or math.huge
        local db = pb and (hrp.Position - pb.Position).Magnitude or math.huge
        return da < db
    end)
end

-- ================================================================
-- ITEM DROP DETECTION
-- ================================================================
local DROP_ITEM_NAMES = {
    "Fragment", "Mastery", "Beli", "Money", "BossItem",
    "DragonScale", "BoneFrag", "MysteriousFragment",
    "PowerFragment", "EternalFragment", "DarkFragment",
    "Shard", "KillerShard", "EnchantedScroll",
    "Bomb", "Shield",
}

local function isDropItem(name)
    local lo = name:lower()
    for _, n in pairs(DROP_ITEM_NAMES) do
        if lo:find(n:lower(), 1, true) then return true end
    end
    return false
end

local dropDetected = false
local dropConn = nil

local function hookDropDetection()
    if dropConn then dropConn:Disconnect() end
    dropDetected = false
    dropConn = Workspace.DescendantAdded:Connect(function(obj)
        if not CFG.StopOnDrop then return end
        if isDropItem(obj.Name) then
            dropDetected = true
        end
    end)
end

-- ================================================================
-- COLLECT REMOTE
-- ================================================================
local function invokeCollect(part)
    safe(function()
        local rem = ReplicatedStorage:FindFirstChild("Remotes")
        if rem then
            local cf = rem:FindFirstChild("CommF_")
            if cf then
                cf:InvokeServer("ChestPickup", part)
                cf:InvokeServer("GetChest", part)
                cf:InvokeServer("CollectItem", part)
                cf:InvokeServer("OpenChest", part)
            end
        end
    end)
end

local function touchCollect(part)
    local hrp = getHRP()
    if not hrp then return end
    safe(function()
        hrp.CFrame = part.CFrame * CFrame.new(0, -1.5, 0)
    end)
end

-- ================================================================
-- MAIN COLLECT LOOP
-- ================================================================
local collectThread  = nil
local totalCollected = 0
local sessionPaused  = false
local statusMsg      = "OFFLINE"
local statusColor    = C.DIM

local function setStatus(msg, col)
    statusMsg = msg; statusColor = col or C.TEXT
end

local function stopFarm()
    CFG.Enabled = false
    collectThread = nil
    setStatus("OFFLINE", C.DIM)
end

local function startFarm()
    if collectThread then return end
    CFG.Enabled = true
    dropDetected = false
    hookDropDetection()
    hookNewDescendants()

    collectThread = task.spawn(function()
        local batchCount = 0

        while CFG.Enabled do
            -- 1. Item drop check
            if dropDetected and CFG.StopOnDrop then
                setStatus("⚠ ITEM DROP — DỪNG", C.GOLD)
                task.wait(3)
                dropDetected = false
                setStatus("RUNNING", C.GREEN)
            end

            -- FIX 1: Nếu AutoCollect tắt thì chỉ scan/ESP, không nhặt
            if not CFG.AutoCollect then
                setStatus("⏸ AUTO COLLECT TẮT", C.DIM)
                cleanupGone()
                if #ScannedChests == 0 then fullScan() end
                task.wait(1)
                continue
            end

            -- 2. Cleanup rương đã biến (đồng thời xóa ESP)
            cleanupGone()

            -- 3. Scan thêm nếu list trống
            if #ScannedChests == 0 then
                setStatus("🔍 SCANNING...", C.BLUE)
                fullScan()
                task.wait(CFG.ScanInterval)
                if #ScannedChests == 0 then
                    setStatus("✅ HẾT RƯƠNG", C.GREEN)
                    task.wait(2)
                end
                continue
            end

            -- 4. Pause sau mỗi N rương
            if batchCount >= CFG.PauseEvery then
                batchCount = 0
                setStatus(string.format("⏸ NGHỈ %ds...", CFG.PauseDuration), C.GOLD)
                task.wait(CFG.PauseDuration)
                setStatus("RUNNING", C.GREEN)
            end

            -- 5. Lấy rương gần nhất chưa nhặt
            sortDist()
            local data = nil
            for _, d in pairs(ScannedChests) do
                -- FIX 4: bỏ qua rương đã nhặt (chờ server xóa)
                if d.collected then continue end
                local cf = getChestCFrame(d.obj)
                if cf and not wasCollected(cf.Position) and d.obj.Parent then
                    data = d; break
                end
            end

            if not data then
                setStatus("✅ ĐÃ NHẶT HẾT", C.GREEN)
                task.wait(1)
                continue
            end

            -- 6. Teleport đến rương
            local cf = getChestCFrame(data.obj)
            if not cf then
                -- rương mất, để cleanupGone xử lý
                data.collected = true
                continue
            end

            local d = dist(cf.Position)
            setStatus(string.format("🚀 TP → %s (%.0f st)", data.obj.Name, d), C.BLUE)

            if d > CFG.CollectRadius then
                bypassTP(cf * CFrame.new(0, 3.2, 0))
                task.wait(0.1)
            end

            -- 7. Nhặt
            local part = getChestPart(data.obj)
            if part and data.obj.Parent then
                invokeCollect(part)
                touchCollect(part)
                task.wait(0.15)

                -- FIX 3+4: Đánh dấu collected, KHÔNG xóa khỏi ScannedChests ngay.
                -- ESP sẽ tồn tại đến khi cleanupGone() phát hiện rương biến mất.
                -- alreadyScanned() tiếp tục block fullScan() khỏi re-add rương này.
                markCollected(cf.Position)
                data.collected = true     -- flag nội bộ để skip trong step 5
                batchCount = batchCount + 1
                totalCollected = totalCollected + 1
                setStatus(string.format("✅ Đã nhặt %d | batch %d/%d",
                    totalCollected, batchCount, CFG.PauseEvery), C.GREEN)
            else
                -- Rương biến mất trước khi nhặt
                data.collected = true
            end

            task.wait(0.05)
        end -- while

        collectThread = nil
        setStatus("OFFLINE", C.DIM)
    end)
end

-- ================================================================
-- UI
-- ================================================================
for _, v in pairs(CoreGui:GetChildren()) do
    if v.Name == "SH_CF2" then v:Destroy() end
end

local Scr = Instance.new("ScreenGui")
Scr.Name = "SH_CF2"
Scr.Parent = CoreGui
Scr.ResetOnSpawn = false
Scr.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Scr.IgnoreGuiInset = true
Scr.DisplayOrder = 100

local function mkC(p, r) local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(0,r or 6); c.Parent=p; return c end
local function mkS(p, col, th) local s=Instance.new("UIStroke"); s.Color=col; s.Thickness=th or 1; s.Parent=p; return s end
local function mkL(p, txt, sz, col, font, pos, siz, xa)
    local l=Instance.new("TextLabel"); l.Parent=p; l.BackgroundTransparency=1
    l.Text=txt or ""; l.TextSize=sz or 12; l.TextColor3=col or C.TEXT
    l.Font=font or Enum.Font.Gotham
    l.Position=pos or UDim2.new(0,0,0,0); l.Size=siz or UDim2.new(1,0,1,0)
    l.TextXAlignment=xa or Enum.TextXAlignment.Left; l.TextWrapped=true; return l
end

-- Toggle button
local TBtn = Instance.new("TextButton")
TBtn.Parent = Scr
TBtn.BackgroundColor3 = C.BG
TBtn.Position = UDim2.new(0, 15, 1, -80)
TBtn.Size = UDim2.new(0, 50, 0, 50)
TBtn.Text = "💰"; TBtn.TextSize = 22
TBtn.Font = Enum.Font.GothamBold
TBtn.TextColor3 = C.GOLD
TBtn.AutoButtonColor = false
TBtn.ZIndex = 25
mkC(TBtn, 100); mkS(TBtn, C.GOLD, 2)

-- Main frame — FIX: không dùng Draggable=true (can thiệp slider input)
local Main = Instance.new("Frame")
Main.Name = "SH_CFMain"
Main.Parent = Scr
Main.BackgroundColor3 = C.BG
Main.BackgroundTransparency = 0.03
Main.Position = UDim2.new(0, 80, 1, -440)
Main.Size = UDim2.new(0, 340, 0, 420)
Main.Active = true
-- Draggable = false; dùng custom drag ở title bar bên dưới
mkC(Main, 10); mkS(Main, C.GOLD, 1)

-- Custom drag qua title bar
local dragging, dragStart, startPos = false, nil, nil
local titleBar = Instance.new("TextButton")
titleBar.Parent = Main
titleBar.BackgroundTransparency = 1
titleBar.Position = UDim2.new(0,0,0,0)
titleBar.Size = UDim2.new(1,0,0,46)
titleBar.Text = ""
titleBar.ZIndex = 5
titleBar.AutoButtonColor = false
titleBar.MouseButton1Down:Connect(function(x, y)
    dragging = true
    dragStart = Vector2.new(x, y)
    startPos = Main.Position
end)
UIS.InputChanged:Connect(function(inp)
    if dragging and inp.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = Vector2.new(inp.Position.X, inp.Position.Y) - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)
UIS.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Header
mkL(Main, "💰 CHEST FARM v2", 16, C.GOLD, Enum.Font.GothamBold,
    UDim2.new(0,12,0,8), UDim2.new(1,-14,0,22))
mkL(Main, "All Seas | Bypass | Smart Queue", 10, C.DIM, Enum.Font.Gotham,
    UDim2.new(0,12,0,28), UDim2.new(1,-14,0,14))

local HDivF = Instance.new("Frame",Main)
HDivF.BackgroundColor3=C.GOLD; HDivF.BackgroundTransparency=0.6
HDivF.Position=UDim2.new(0,0,0,46); HDivF.Size=UDim2.new(1,0,0,1)

-- Status bar
local SBar = Instance.new("Frame",Main)
SBar.BackgroundColor3=C.PANEL; SBar.BackgroundTransparency=0.15
SBar.Position=UDim2.new(0,10,0,54); SBar.Size=UDim2.new(1,-20,0,30)
mkC(SBar,6); mkS(SBar, Color3.fromRGB(40,40,40), 1)

local SDot = Instance.new("Frame",SBar)
SDot.BackgroundColor3=Color3.fromRGB(80,80,80)
SDot.AnchorPoint=Vector2.new(0,0.5); SDot.Position=UDim2.new(0,10,0.5,0)
SDot.Size=UDim2.new(0,8,0,8); mkC(SDot,100)

local STxt = mkL(SBar,"OFFLINE",11,C.DIM,Enum.Font.GothamBold,
    UDim2.new(0,26,0,0),UDim2.new(0.6,0,1,0))

local CountL = mkL(SBar,"0 rương | 0 nhặt",10,C.GOLD,Enum.Font.Gotham,
    UDim2.new(0.38,0,0,0),UDim2.new(0.62,-8,1,0),Enum.TextXAlignment.Right)

-- ================================================================
-- TOGGLE HELPER
-- ================================================================
local function addToggle(yPos, labelTxt, default, callback)
    local f = Instance.new("Frame",Main)
    f.BackgroundColor3=C.ITEM; f.BackgroundTransparency=0.18
    f.Position=UDim2.new(0,10,0,yPos); f.Size=UDim2.new(1,-20,0,28)
    mkC(f,6); mkS(f,Color3.fromRGB(35,35,35),1)
    mkL(f,labelTxt,12,C.TEXT,Enum.Font.Gotham,
        UDim2.new(0,10,0,0),UDim2.new(1,-52,1,0))
    local state=default
    local sb=Instance.new("TextButton",f)
    sb.BackgroundColor3=state and C.RED or C.OFF
    sb.AnchorPoint=Vector2.new(1,0.5); sb.Position=UDim2.new(1,-8,0.5,0)
    sb.Size=UDim2.new(0,36,0,16); sb.Text=""; sb.AutoButtonColor=false
    mkC(sb,100)
    local kn=Instance.new("Frame",sb)
    kn.BackgroundColor3=C.WHITE; kn.AnchorPoint=Vector2.new(0,0.5)
    kn.Position=state and UDim2.new(1,-14,0.5,0) or UDim2.new(0,2,0.5,0)
    kn.Size=UDim2.new(0,12,0,12); mkC(kn,100)
    sb.MouseButton1Click:Connect(function()
        state=not state
        tw(sb,0.15,{BackgroundColor3=state and C.RED or C.OFF})
        tw(kn,0.15,{Position=state and UDim2.new(1,-14,0.5,0) or UDim2.new(0,2,0.5,0)})
        callback(state)
    end)
    return sb, kn, f
end

-- ================================================================
-- TOGGLES UI
-- ================================================================
local Div2 = Instance.new("Frame",Main)
Div2.BackgroundTransparency=0.7; Div2.BackgroundColor3=C.GOLD
Div2.Position=UDim2.new(0,10,0,90); Div2.Size=UDim2.new(1,-20,0,1)

mkL(Main,"CÀI ĐẶT",10,C.GOLD,Enum.Font.GothamBold,
    UDim2.new(0,14,0,96),UDim2.new(1,0,0,14))

-- FIX 1: AutoCollect toggle giờ thực sự kiểm soát việc nhặt (loop đọc CFG.AutoCollect)
addToggle(114,"Auto Collect Rương",true,function(v) CFG.AutoCollect=v end)
addToggle(148,"ESP Hiện Rương",true,function(v)
    CFG.ShowESP=v
    for _,d in pairs(ScannedChests) do
        safe(function()
            if d.esp then d.esp:Destroy(); d.esp=nil end
            if v then d.esp=makeESP(d.obj) end
        end)
    end
end)
addToggle(182,"Bypass Anti-Cheat TP",true,function(v) CFG.UseBypass=v end)
addToggle(216,"Dừng Khi Item Rơi Ra",true,function(v) CFG.StopOnDrop=v end)

-- ================================================================
-- SLIDERS — FIX 2: rewrite hoàn toàn, không phụ thuộc Frame.InputBegan
-- ================================================================
local Div3 = Instance.new("Frame",Main)
Div3.BackgroundTransparency=0.7; Div3.BackgroundColor3=C.GOLD
Div3.Position=UDim2.new(0,10,0,250); Div3.Size=UDim2.new(1,-20,0,1)

mkL(Main,"Dừng sau N rương:",12,C.TEXT,Enum.Font.Gotham,
    UDim2.new(0,14,0,258),UDim2.new(0.55,0,0,16))
local PNVal = mkL(Main,"5",13,C.GOLD,Enum.Font.GothamBold,
    UDim2.new(1,-40,0,258),UDim2.new(0,30,0,16),Enum.TextXAlignment.Right)

local PNTrack = Instance.new("Frame",Main)
PNTrack.BackgroundColor3=C.OFF; PNTrack.Position=UDim2.new(0,10,0,278)
PNTrack.Size=UDim2.new(1,-20,0,10); mkC(PNTrack,100)
-- hit area rộng hơn để dễ click
local PNHit = Instance.new("TextButton",PNTrack)
PNHit.BackgroundTransparency=1; PNHit.Size=UDim2.new(1,0,1,0)
PNHit.Text=""; PNHit.AutoButtonColor=false; PNHit.ZIndex=10

local PNFill = Instance.new("Frame",PNTrack)
PNFill.BackgroundColor3=C.GOLD; PNFill.Size=UDim2.new(0.4,0,1,0); mkC(PNFill,100)
PNFill.ZIndex=2

local PNKnob = Instance.new("Frame",PNTrack)
PNKnob.BackgroundColor3=C.WHITE; PNKnob.AnchorPoint=Vector2.new(0.5,0.5)
PNKnob.Position=UDim2.new(0.4,0,0.5,0); PNKnob.Size=UDim2.new(0,16,0,16)
mkC(PNKnob,100); PNKnob.ZIndex=3

mkL(Main,"Thời gian nghỉ (giây):",12,C.TEXT,Enum.Font.Gotham,
    UDim2.new(0,14,0,295),UDim2.new(0.55,0,0,16))
local PDVal = mkL(Main,"3s",13,C.GOLD,Enum.Font.GothamBold,
    UDim2.new(1,-40,0,295),UDim2.new(0,30,0,16),Enum.TextXAlignment.Right)

local PDTrack = Instance.new("Frame",Main)
PDTrack.BackgroundColor3=C.OFF; PDTrack.Position=UDim2.new(0,10,0,315)
PDTrack.Size=UDim2.new(1,-20,0,10); mkC(PDTrack,100)
local PDHit = Instance.new("TextButton",PDTrack)
PDHit.BackgroundTransparency=1; PDHit.Size=UDim2.new(1,0,1,0)
PDHit.Text=""; PDHit.AutoButtonColor=false; PDHit.ZIndex=10

local PDFill = Instance.new("Frame",PDTrack)
PDFill.BackgroundColor3=C.BLUE; PDFill.Size=UDim2.new(0.2,0,1,0); mkC(PDFill,100)
PDFill.ZIndex=2

local PDKnob = Instance.new("Frame",PDTrack)
PDKnob.BackgroundColor3=C.WHITE; PDKnob.AnchorPoint=Vector2.new(0.5,0.5)
PDKnob.Position=UDim2.new(0.2,0,0.5,0); PDKnob.Size=UDim2.new(0,16,0,16)
mkC(PDKnob,100); PDKnob.ZIndex=3

-- FIX 2: Slider helper — tính giá trị từ mouse X tuyệt đối
local function applySlider(track, fill, knob, mouseX, minV, maxV, step, onVal)
    local ap = track.AbsolutePosition
    local as = track.AbsoluteSize
    if as.X <= 0 then return end
    local rel = math.clamp((mouseX - ap.X) / as.X, 0, 1)
    local raw = minV + rel * (maxV - minV)
    local v   = math.floor(raw / step + 0.5) * step
    v = math.clamp(v, minV, maxV)
    local p = (v - minV) / (maxV - minV)
    fill.Size           = UDim2.new(p, 0, 1, 0)
    knob.Position       = UDim2.new(p, 0, 0.5, 0)
    onVal(v)
end

local pnDrag, pdDrag = false, false

-- Click trên track (hit button)
PNHit.MouseButton1Down:Connect(function()
    pnDrag = true
    applySlider(PNTrack,PNFill,PNKnob, Mouse.X, 1,20,1, function(v)
        CFG.PauseEvery=v; PNVal.Text=tostring(v) end)
end)
PDHit.MouseButton1Down:Connect(function()
    pdDrag = true
    applySlider(PDTrack,PDFill,PDKnob, Mouse.X, 1,15,1, function(v)
        CFG.PauseDuration=v; PDVal.Text=v.."s" end)
end)

-- Drag (mouse move)
UIS.InputChanged:Connect(function(inp)
    if inp.UserInputType ~= Enum.UserInputType.MouseMovement then return end
    if pnDrag then
        applySlider(PNTrack,PNFill,PNKnob, inp.Position.X, 1,20,1, function(v)
            CFG.PauseEvery=v; PNVal.Text=tostring(v) end)
    end
    if pdDrag then
        applySlider(PDTrack,PDFill,PDKnob, inp.Position.X, 1,15,1, function(v)
            CFG.PauseDuration=v; PDVal.Text=v.."s" end)
    end
end)

-- Mouse release — kết thúc drag dù chuột ở đâu
UIS.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 then
        pnDrag = false; pdDrag = false
    end
end)

-- ================================================================
-- BOTTOM BUTTONS
-- ================================================================
local function mkBtn(xPos, w, txt, col, yPos, cb)
    local b = Instance.new("TextButton",Main)
    b.BackgroundColor3=col; b.BackgroundTransparency=0.38
    b.Position=UDim2.new(0,xPos,0,yPos or 388)
    b.Size=UDim2.new(0,w,0,22)
    b.Text=txt; b.TextColor3=C.WHITE; b.TextSize=11
    b.Font=Enum.Font.GothamBold; b.AutoButtonColor=false; mkC(b,5)
    b.MouseButton1Click:Connect(cb)
    b.MouseEnter:Connect(function() tw(b,0.1,{BackgroundTransparency=0.08}) end)
    b.MouseLeave:Connect(function() tw(b,0.1,{BackgroundTransparency=0.38}) end)
    return b
end

mkBtn(10, 95, "🔍 SCAN", C.GOLD, 335, function()
    task.spawn(fullScan)
end)
mkBtn(113, 95, "🗑 RESET", C.RED, 335, function()
    for _,d in pairs(ScannedChests) do removeESP(d) end
    ScannedChests = {}
    CollectedPositions = {}
    totalCollected = 0
end)
mkBtn(216, 114, "📍 TP NEAREST", C.GREEN, 335, function()
    sortDist()
    local d = ScannedChests[1]
    if d and d.obj and d.obj.Parent then
        local cf = getChestCFrame(d.obj)
        if cf then bypassTP(cf * CFrame.new(0,3.2,0)) end
    end
end)

-- START/STOP button
local startY = 361
local StartBtn = Instance.new("TextButton",Main)
StartBtn.BackgroundColor3=Color3.fromRGB(22,22,22)
StartBtn.BackgroundTransparency=0.08
StartBtn.AnchorPoint=Vector2.new(0.5,0)
StartBtn.Position=UDim2.new(0.5,0,0,startY)
StartBtn.Size=UDim2.new(1,-20,0,28)
StartBtn.Text="▶  START CHEST FARM"
StartBtn.TextColor3=C.GOLD; StartBtn.TextSize=14
StartBtn.Font=Enum.Font.GothamBold; StartBtn.AutoButtonColor=false
mkC(StartBtn,7); mkS(StartBtn,C.GOLD,1)

local farmOn = false
StartBtn.MouseButton1Click:Connect(function()
    farmOn = not farmOn
    if farmOn then
        StartBtn.Text="⏹  STOP CHEST FARM"
        StartBtn.TextColor3=C.RED
        SDot.BackgroundColor3=C.GREEN
        STxt.Text="RUNNING"; STxt.TextColor3=C.GREEN
        startFarm()
    else
        StartBtn.Text="▶  START CHEST FARM"
        StartBtn.TextColor3=C.GOLD
        SDot.BackgroundColor3=Color3.fromRGB(80,80,80)
        STxt.Text="OFFLINE"; STxt.TextColor3=C.DIM
        stopFarm()
    end
end)

TBtn.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

-- ================================================================
-- UI REFRESH LOOP
-- ================================================================
task.spawn(function()
    while true do
        if CFG.Enabled then
            STxt.Text = statusMsg
            STxt.TextColor3 = statusColor
            SDot.BackgroundColor3 = statusColor
        end

        for _, d in pairs(ScannedChests) do
            safe(function()
                if d.esp and d.obj and d.obj.Parent then
                    local cf = getChestCFrame(d.obj)
                    if cf then
                        local dst = dist(cf.Position)
                        local dl = d.esp:FindFirstChild("DistL", true)
                        if dl then dl.Text = string.format("%.0f st", dst) end
                    end
                end
            end)
        end

        -- Đếm rương chưa nhặt
        local pending = 0
        for _, d in pairs(ScannedChests) do
            if not d.collected then pending = pending + 1 end
        end
        CountL.Text = string.format("%d rương | %d nhặt", pending, totalCollected)

        task.wait(0.4)
    end
end)

-- Scan lần đầu khi load
task.spawn(function()
    task.wait(1)
    fullScan()
    hookNewDescendants()
end)

-- Periodic re-scan
task.spawn(function()
    while true do
        task.wait(CFG.ScanInterval * 5)
        if CFG.Enabled then
            safe(fullScan)
        end
    end
end)

print("[Switch Hub] Chest Farm v2 FIXED loaded! All Seas ready.")
