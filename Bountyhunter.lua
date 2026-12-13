-- ============================================================================
-- TzuanLogEnv (.lph) Luraph Deobfuscator — Luraph v15.2 (devirt + luaclean)
-- Discord https://discord.com/invite/usv255Pw4t
-- Time: 13381.09 ms | Strings: 342 | URLs: 4 | Webhooks: 0
-- ============================================================================

repeat
	wait()
until game:IsLoaded()

local obj = setmetatable({}, {
	__index = function(arg, arg2)
		return game:GetService(arg2)
	end,
})

local workspace = obj.Workspace
local replicatedStorage = obj.ReplicatedStorage
local players = obj.Players
local lighting = obj.Lighting
local virtualInputManager = obj.VirtualInputManager
local localPlayer = players and players.LocalPlayer
local genv = getgenv() or _G

if typeof(genv.NightHubAutoBountyENV) == "table" then
end

local now = tick()
genv.AutoBountyRun = now

if not genv.ConfigAutoBounty then
	local function fn()
		return {
			Team = "Marines",
			Settings = {
				SkipRaceV4 = true,
				SkipRace = { "Shark" },
				SkipFruits = { "Kitsune-Kitsune", "Buddha-Buddha", "Leopard-Leopard", "Yeti-Yeti" },
				AutoTurnV4 = true,
				AutoTurnV3 = true,
				SpectateTarget = true,
				DodgeSkills = {
					"Kitsune.C",
					"Kitsune.ZTransformed",
					"Ghoul.Grab",
					"Ghoul.Tentacle",
					"Portal.XInit",
					"Door.X",
					"CursedDualKatana.Z",
					"CursedDualKatana.X",
					"TrueTripleKatana.Skill2",
					"SoulGuitar.Z",
					"SoulGuitar.XChargeUp",
				},
				SkipSeaEvent = true,
				InstantTP = true,
				SafeMode = { true, 30, 50 },
			},
			Weapons = {
				Melee = { true, { true, 0, 0.1 }, { true, 0, 0.1 }, { true, 0, 0.1 } },
				Sword = { true, { true, 0, 0.1 }, { true, 0, 0.1 } },
				Gun = { true, { true, 0, 0.1 }, { true, 0, 0.1 } },
				["Blox Fruit"] = {
					true,
					{ true, 0, 0.1 },
					{ true, 0, 0.1 },
					{ true, 0, 0.1 },
					{ true, 0, 0.1 },
					{ true, 0, 0.1 },
				},
			},
			Webhooks = { false, "" },
			BountyLock = { false, 30000000 },
		}
	end

	genv.ConfigAutoBounty = fn()
end

while true do
	local team = localPlayer.Team
	local flag = not team
	local neutral

	if team then
		neutral = localPlayer.Neutral
	else
		neutral = flag
	end

	if neutral then
		pcall(function()
			replicatedStorage:WaitForChild("Remotes").CommF_:InvokeServer("SetTeam2", genv.ConfigAutoBounty.Team)
		end)

		task.wait(1)
		continue
	end

	break
end

local character

if localPlayer then
	character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
else
	character = localPlayer.CharacterAdded:Wait()
end

local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")

localPlayer.CharacterAdded:Connect(function(character2)
	character = character2
	humanoidRootPart = character2:WaitForChild("HumanoidRootPart")
	humanoid = character2:WaitForChild("Humanoid")
end)

local tbl = { TargetUtility = {}, TweenUtility = {}, SkillsUtility = {} }
local tbl2 = { Blacklist = {} }
local v, data

if isfile("AutoBountyDangerous.json") then
	v = tbl2
	data = obj.HttpService:JSONDecode(readfile("AutoBountyDangerous.json")) or {}
else
	v = tbl2
	data = {}
end

v.Dangerous = data
tbl.StateUtility = v
tbl.AimUtility = {}
tbl.BoatUtility = {}
tbl.HopUtility = {}
tbl.EspUtility = {}
tbl.GravityUtility = {}

if genv.AutoBountyUI then
	task.spawn(pcall, genv.AutoBountyUI.Destroy)
end

local function fn()
	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local TweenService = game:GetService("TweenService")
	local UserInputService = game:GetService("UserInputService")
	local ContentProvider = game:GetService("ContentProvider")
	local CoreGui = game:GetService("CoreGui")

	local tbl3 = {
		Sheets = {
			"rbxassetid://111165532119193",
			"rbxassetid://86336842923727",
			"rbxassetid://93406097041560",
			"rbxassetid://104045621137072",
		},
		Cell = Vector2.new(132, 150),
		Columns = 7,
		PerSheet = 42,
		Seat = 0.84,
		Frames = 135,
		Fps = 15,
		Font = "rbxasset://fonts/families/GothamSSm.json",
		Icons = {
			Reset = "rbxassetid://123859186707866",
			Hop = "rbxassetid://133806359442001",
			Skip = "rbxassetid://75620219468508",
		},
		Size = Vector2.new(560, 286),
	}

	local tbl4

	tbl4 = {
		Labels = {},
		Callbacks = {},
		History = {},
		Earned = 0,
		Shown = 0,
		Total = 0,
		Kills = 0,
		Target = {},
		Started = os.clock(),
		Session = os.clock(),
		New = function(arg, arg2, arg3)
			local instance = Instance.new(arg)

			if instance:IsA("GuiBase2d") then
				instance.AutoLocalize = false
			end

			local parent = arg2.Parent
			arg2.Parent = nil

			for k, v2 in arg2 do
				instance[k] = v2
			end

			local tbl5 = arg3 or {}

			for _, v2 in tbl5 do
				v2.Parent = instance
			end

			instance.Parent = parent
			return instance
		end,
		Corner = function(arg)
			return tbl4.New("UICorner", { CornerRadius = UDim.new(0, arg) })
		end,
		Text = function(arg, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
			local new = tbl4.New

			local tbl5 = {
				Parent = arg,
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(arg6, arg7),
				Size = UDim2.fromOffset(arg8, arg3 + 4),
				FontFace = Font.new(tbl3.Font, Enum.FontWeight[arg4]),
				Text = arg2,
				TextSize = arg3,
				TextColor3 = Color3.new(1, 1, 1),
				TextTransparency = arg5,
			}

			local textXAlignment = Enum.TextXAlignment
			local v2, str

			if arg9 then
				v2 = textXAlignment
				str = arg9
			else
				v2 = textXAlignment
				str = "Left"
			end

			tbl5.TextXAlignment = v2[str]
			tbl5.RichText = true
			return new("TextLabel", tbl5)
		end,
		Row = function(arg, arg2, arg3, arg4)
			tbl4.Text(arg, arg3, 11, "Regular", 0.38, 14, arg4, 120)
			tbl4.Labels[arg2] = tbl4.Text(arg, "-", 11, "Medium", 0, 120, arg4, 131, "Right")
		end,
		Card = function(arg, arg2, arg3)
			local CanvasGroup = tbl4.New("CanvasGroup", {
				Parent = arg,
				Position = UDim2.fromOffset(arg3, 42),
				Size = UDim2.new(0, 265, 0, 196),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BackgroundTransparency = 0.95,
			}, { tbl4.Corner(10) })

			tbl4.Text(CanvasGroup, arg2, 10, "Bold", 0.62, 14, 12, 200)
			return CanvasGroup
		end,
		Button = function(arg, arg2, arg3, arg4, arg5, arg6)
			local Frame = tbl4.New("Frame", {
				Parent = arg,
				Position = UDim2.fromOffset(arg4, 246),
				Size = UDim2.fromOffset(arg5, 30),
				BackgroundTransparency = 1,
			})

			local v2, ImageLabel

			if arg6 then
				v2 = Frame

				ImageLabel = tbl4.New("ImageLabel", {
					Parent = v2,
					Position = UDim2.new(0, -22, 0, -22),
					Size = UDim2.new(1, 44, 1, 44),
					BackgroundTransparency = 1,
					Image = "rbxassetid://105435437124052",
					ImageTransparency = 1,
					ScaleType = Enum.ScaleType.Slice,
					SliceCenter = Rect.new(60, 60, 68, 68),
					SliceScale = 0.6,
				})
			else
				v2 = Frame
				ImageLabel = arg6
			end

			local new = tbl4.New
			local tbl5 = { Parent = v2, Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1) }
			local v3, v4, backgroundTransparency

			if arg6 then
				v3 = new
				v4 = tbl5
				backgroundTransparency = 0
			else
				v3 = new
				v4 = tbl5
				backgroundTransparency = 0.95
			end

			v4.BackgroundTransparency = backgroundTransparency
			v4.AutoButtonColor = false
			v4.Text = ""
			local TextButton = v3("TextButton", v4, { tbl4.Corner(8) })
			local color

			if arg6 then
				color = Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279)
			else
				color = Color3.new(1, 1, 1)
			end

			tbl4.New("ImageLabel", {
				Parent = TextButton,
				BackgroundTransparency = 1,
				Position = UDim2.new(0, 12, 0, 8),
				Size = UDim2.new(0, 14, 0, 14),
				Image = tbl3.Icons[arg2],
				ImageColor3 = color,
				ImageTransparency = 0.2,
			})

			tbl4.Text(TextButton, arg3, 11, "Medium", 0, 32, 7, arg5 - 40).TextColor3 = color
			local backgroundTransparency2 = TextButton.BackgroundTransparency

			TextButton.MouseEnter:Connect(function()
				local create = TweenService.Create
				local v5 = TweenService
				local v6 = TextButton
				local tweenInfo = TweenInfo.new(0.15)
				local tbl6 = {}
				local backgroundTransparency3

				if arg6 then
					backgroundTransparency3 = 0.08
				else
					backgroundTransparency3 = 0.91
				end

				tbl6.BackgroundTransparency = backgroundTransparency3
				create(v5, v6, tweenInfo, tbl6):Play()

				if ImageLabel then
					TweenService:Create(ImageLabel, TweenInfo.new(0.2), { ImageTransparency = 0 }):Play()
				end
			end)

			TextButton.MouseLeave:Connect(function()
				local tbl6 = { BackgroundTransparency = backgroundTransparency2 }
				TweenService:Create(TextButton, TweenInfo.new(0.15), tbl6):Play()

				if ImageLabel then
					TweenService:Create(ImageLabel, TweenInfo.new(0.2), { ImageTransparency = 1 }):Play()
				end
			end)

			TextButton.Activated:Connect(function()
				if arg2 == "Reset" then
					tbl4.Reset()

					if tbl4.Callbacks[arg2] then
						task.spawn(tbl4.Callbacks[arg2])
					end
				elseif tbl4.Callbacks[arg2] then
					task.spawn(tbl4.Callbacks[arg2])
					return
				end
			end)
		end,
		Create = function()
			local ScreenGui = tbl4.New("ScreenGui", {
				Name = "AutoBountyUI",
				ResetOnSpawn = false,
				ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
				IgnoreGuiInset = true,
			})

			if
				not pcall(function()
					ScreenGui.Parent = gethui()
				end) and not pcall(function()
					ScreenGui.Parent = CoreGui
				end)
			then
				ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
			end

			tbl4.Gui = ScreenGui

			local Frame = tbl4.New("Frame", {
				Parent = ScreenGui,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, 0),
				Size = UDim2.fromOffset(tbl3.Size.X, tbl3.Size.Y),
				BackgroundTransparency = 1,
			})

			local UIScale = tbl4.New("UIScale", { Parent = Frame, Scale = 0.92 })
			local new = tbl4.New

			local CanvasGroup = tbl4.New("CanvasGroup", {
				Parent = Frame,
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundColor3 = Color3.new(0.086274512112140656, 0.094117648899555206, 0.11764705926179886),
				BackgroundTransparency = 0.09,
				GroupTransparency = 1,
			}, { tbl4.Corner(14), new("UIStroke", { Color = Color3.new(1, 1, 1), Transparency = 0.93 }) })

			local v2 = tbl4
			tbl4.Holder = Frame
			v2.Window = CanvasGroup
			local v3 = UIScale
			local v4 = CanvasGroup
			local CanvasGroup2 = tbl4.New(
				"CanvasGroup",
				{ Parent = CanvasGroup, Size = UDim2.new(1, 0, 0, 38), BackgroundTransparency = 1 }
			)

			for k, v5 in { "Close", "Minimize", "None" } do
				local v6 = ({
					Color3.new(1, 0.37254902720451355, 0.34117648005485535),
					Color3.new(0.99607843160629272, 0.73725491762161255, 0.18039216101169586),
					Color3.new(0.15686275064945221, 0.78431373834609985, 0.25098040699958801),
				})[k]

				local ImageLabel = tbl4.New("ImageLabel", {
					Parent = CanvasGroup2,
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromOffset(19.5 + (k - 1) * 18, 18.5),
					Size = UDim2.new(0, 34, 0, 34),
					BackgroundTransparency = 1,
					Image = "rbxassetid://113664543480256",
					ImageColor3 = v6,
					ImageTransparency = 1,
				})

				local TextButton = tbl4.New("TextButton", {
					Parent = CanvasGroup2,
					Position = UDim2.fromOffset(14 + (k - 1) * 18, 13),
					Size = UDim2.new(0, 11, 0, 11),
					BackgroundColor3 = v6,
					AutoButtonColor = false,
					Text = "",
				}, { tbl4.Corner(6) })

				TextButton.MouseEnter:Connect(function()
					TweenService:Create(ImageLabel, TweenInfo.new(0.2), { ImageTransparency = 0.1 }):Play()
				end)

				TextButton.MouseLeave:Connect(function()
					TweenService:Create(ImageLabel, TweenInfo.new(0.2), { ImageTransparency = 1 }):Play()
				end)

				TextButton.Activated:Connect(function()
					if v5 == "Close" then
						return tbl4.Destroy()
					end

					if v5 == "Minimize" then
						tbl4.Minimize()
					end
				end)
			end

			tbl4.Text(
				CanvasGroup2,
				'Levi Ackerman  <font transparency="0.62">Levi Hub</font>',
				12,
				"Bold",
				0,
				76,
				11,
				200
			)

			local Frame2 = tbl4.New("Frame", {
				Parent = CanvasGroup2,
				Position = UDim2.new(0, 224, 0, 8),
				Size = UDim2.new(0, 84, 0, 22),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BackgroundTransparency = 0.95,
			}, { tbl4.Corner(11) })

			tbl4.Labels.Pulse = tbl4.New("Frame", {
				Parent = Frame2,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0, 13, 0, 11),
				Size = UDim2.new(0, 6, 0, 6),
				BackgroundColor3 = Color3.new(1, 1, 1),
			}, { tbl4.Corner(6) })

			tbl4.New("Frame", {
				Parent = Frame2,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0, 13, 0, 11),
				Size = UDim2.new(0, 6, 0, 6),
				BackgroundColor3 = Color3.new(1, 1, 1),
			}, { tbl4.Corner(6) })

			tbl4.Labels.Status = tbl4.Text(Frame2, "Running", 11, "Medium", 0.38, 22, 2, 58)
			local v5 = tbl4.Card(v4, "SESSION", 10)
			tbl4.Labels.Earned = tbl4.Text(v5, "+0", 30, "Bold", 0, 14, 28, 237)
			tbl4.Text(v5, "Bounty earned", 11, "Regular", 0.38, 14, 62, 200)

			tbl4.Spark = tbl4.New("Frame", {
				Parent = v5,
				Position = UDim2.new(0, 14, 0, 84),
				Size = UDim2.new(0, 237, 0, 32),
				BackgroundTransparency = 1,
			})

			tbl4.Row(v5, "Time", "Time elapsed", 124)
			tbl4.Row(v5, "Kills", "Kills", 146)
			tbl4.Row(v5, "Total", "Total bounty", 168)
			local v6 = tbl4.Card(v4, "TARGET", 285)
			local labels = tbl4.Labels
			local new2 = tbl4.New

			local tbl5 = {
				Parent = tbl4.New("UIStroke", {
					Parent = tbl4.New("Frame", {
						Parent = v6,
						Position = UDim2.new(0, 11, 0, 31),
						Size = UDim2.new(0, 44, 0, 44),
						BackgroundTransparency = 1,
					}, { tbl4.Corner(22) }),
					Color = Color3.new(1, 1, 1),
					Thickness = 1.5,
				}),
			}

			local numberSequence = NumberSequence.new
			local tbl6 = {}
			local v7 = NumberSequenceKeypoint.new(0, 0.3)
			local v8 = NumberSequenceKeypoint.new(0.5, 0.3)
			local v9 = NumberSequenceKeypoint.new(0.51, 1)
			local new3 = NumberSequenceKeypoint.new
			tbl6[1] = v7
			tbl6[2] = v8
			tbl6[3] = v9

			do
				local values = table.pack(new3(1, 1))
				table.move(values, 1, values.n, 4, tbl6)
			end

			tbl5.Transparency = numberSequence(tbl6)
			labels.Ring = new2("UIGradient", tbl5)

			tbl4.Labels.Avatar = tbl4.New("ImageLabel", {
				Parent = v6,
				Position = UDim2.new(0, 14, 0, 34),
				Size = UDim2.new(0, 38, 0, 38),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BackgroundTransparency = 0.91,
			}, { tbl4.Corner(19) })

			tbl4.Labels.Name = tbl4.Text(v6, "Searching...", 18, "Bold", 0, 64, 34, 190)
			tbl4.Labels.Level = tbl4.Text(v6, "-", 11, "Regular", 0.38, 64, 56, 190)
			tbl4.Row(v6, "Distance", "Distance", 84)

			tbl4.Labels.Bar = tbl4.New("Frame", {
				Parent = tbl4.New("Frame", {
					Parent = v6,
					Position = UDim2.new(0, 14, 0, 106),
					Size = UDim2.new(0, 237, 0, 4),
					BackgroundColor3 = Color3.new(1, 1, 1),
					BackgroundTransparency = 0.91,
				}, { tbl4.Corner(2) }),
				Size = UDim2.new(0, 0, 1, 0),
				BackgroundColor3 = Color3.new(1, 1, 1),
			}, { tbl4.Corner(2) })

			tbl4.Row(v6, "Bounty", "Bounty", 124)
			tbl4.Row(v6, "Health", "Health", 146)
			local CanvasGroup3 =
				tbl4.New("CanvasGroup", { Parent = v4, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 })
			tbl4.Button(CanvasGroup3, "Reset", "Reset", 10, 86)
			tbl4.Button(CanvasGroup3, "Hop", "Hop Server", tbl3.Size.X - 248, 112)
			tbl4.Button(CanvasGroup3, "Skip", "Skip Target", tbl3.Size.X - 128, 118, true)

			tbl4.Sprite = tbl4.New("ImageLabel", {
				Parent = tbl4.New("Frame", {
					Parent = Frame,
					Position = UDim2.fromOffset(0, -tbl3.Cell.Y),
					Size = UDim2.new(1, 0, 0, tbl3.Cell.Y + 1),
					BackgroundTransparency = 1,
					ClipsDescendants = true,
				}),
				AnchorPoint = Vector2.new(0.5, 1),
				Position = UDim2.new(0, tbl3.Size.X * tbl3.Seat, 1, tbl3.Cell.Y),
				Size = UDim2.fromOffset(tbl3.Cell.X, tbl3.Cell.Y),
				BackgroundTransparency = 1,
				Image = tbl3.Sheets[1],
				ImageRectSize = tbl3.Cell,
			})

			task.spawn(function()
				local tbl7 = {}

				for _, v10 in tbl3.Sheets do
					table.insert(tbl7, tbl4.New("ImageLabel", { Image = v10 }))
				end

				ContentProvider:PreloadAsync(tbl7)
			end)

			local tbl7 = nil

			CanvasGroup2.InputBegan:Connect(function(input)
				if
					input.UserInputType ~= Enum.UserInputType.MouseButton1
					and input.UserInputType ~= Enum.UserInputType.Touch
				then
					return
				end

				tbl7 = { input.Position, Frame.Position }
			end)

			local v10 = tbl4
			local connections = {}

			local connection = UserInputService.InputChanged:Connect(function(input)
				if tbl7 then
					if
						input.UserInputType ~= Enum.UserInputType.MouseMovement
						and input.UserInputType ~= Enum.UserInputType.Touch
					then
						return
					end

					local n = input.Position - tbl7[1]
					Frame.Position = tbl7[2] + UDim2.fromOffset(n.X, n.Y)
					return
				end
			end)

			local connection2 = UserInputService.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					tbl7 = nil
				elseif input.UserInputType == Enum.UserInputType.Touch then
					tbl7 = nil
				end
			end)

			local heartbeat = RunService.Heartbeat
			local v11 = heartbeat
			local connect = heartbeat.Connect
			local step = tbl4.Step
			connections[1] = connection
			connections[2] = connection2

			do
				local values = table.pack(connect(v11, step))
				table.move(values, 1, values.n, 3, connections)
			end

			v10.Connections = connections
			tbl4.SetTotal(tbl4.Total)
			tbl4.SetTarget()
			tbl4.Reset()
			v3.Scale = 1
			tbl4.Spring(Frame, 40, 0)
			TweenService:Create(v4, TweenInfo.new(0.25), { GroupTransparency = 0 }):Play()

			for k, v12 in { CanvasGroup2, v5, v6 } do
				v12.GroupTransparency = 1
				tbl4.Spring(v12, 28, 0.06 + k * 0.06)

				task.delay(0.06 + k * 0.06, function()
					TweenService:Create(v12, TweenInfo.new(0.2), { GroupTransparency = 0 }):Play()
				end)
			end

			CanvasGroup3.GroupTransparency = 1

			task.delay(0.26, function()
				TweenService:Create(CanvasGroup3, TweenInfo.new(0.2), { GroupTransparency = 0 }):Play()
			end)

			for k, v12 in CanvasGroup3:GetChildren() do
				tbl4.Spring(v12, 24, 0.26 + k * 0.05)
			end

			task.delay(0.45, function()
				TweenService:Create(
					tbl4.Sprite,
					TweenInfo.new(0.7, Enum.EasingStyle.Quint),
					{ Position = UDim2.new(0, tbl3.Size.X * tbl3.Seat, 1, 0) }
				):Play()
			end)

			return tbl4
		end,
		Spring = function(arg, arg2, arg3)
			local position = arg.Position
			arg.Position = position + UDim2.fromOffset(0, arg2)

			task.delay(arg3, function()
				local now2 = os.clock()
				local connection = nil

				connection = RunService.Heartbeat:Connect(function()
					local n = os.clock() - now2
					local v2 = arg
					local v3 = position
					local udim2 = UDim2.fromOffset
					local v4, v5, v6, v7, n2

					if n < 1.2 then
						local v8 = n
						v4 = v2
						v5 = v3
						v6 = udim2
						v7 = v8
						n2 = arg2 * math.exp(-v7 * 7) * math.cos(v7 * 16)
					else
						local v8 = n
						v4 = v2
						v5 = v3
						v6 = udim2
						v7 = v8
						n2 = 0
					end

					v4.Position = v5 + v6(0, n2)

					if v7 >= 1.2 then
						connection:Disconnect()
					end
				end)
			end)
		end,
		Step = function(arg)
			local started = tbl4.Started
			local n = os.clock() - started
			local frames = tbl3.Frames
			local n2 = math.floor(n * tbl3.Fps) % frames
			local n3 = n2 % tbl3.PerSheet
			tbl4.Sprite.Image = tbl3.Sheets[n2 // tbl3.PerSheet + 1]
			tbl4.Sprite.ImageRectOffset = Vector2.new(n3 % tbl3.Columns * tbl3.Cell.X, n3 // tbl3.Columns * tbl3.Cell.Y)
			tbl4.Labels.Ring.Rotation = n * 150 % 360
			local n4 = n / 1.6 % 1
			tbl4.Labels.Pulse.Size = UDim2.fromOffset(6 + n4 * 12, 6 + n4 * 12)
			tbl4.Labels.Pulse.BackgroundTransparency = 0.4 + n4 * 0.6
			tbl4.Shown = tbl4.Shown + (tbl4.Earned - tbl4.Shown) * math.min(1, arg * 5)
			tbl4.Labels.Earned.Text = "+" .. tbl4.Format(math.round(tbl4.Shown))
			local session = tbl4.Session
			local n5 = math.floor(os.clock() - session)
			tbl4.Labels.Time.Text = string.format("%02d:%02d:%02d", n5 // 3600, n5 // 60 % 60, n5 % 60)
		end,
		Format = function(arg)
			return (tostring(math.floor(arg)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
		end,
		Graph = function()
			tbl4.Spark:ClearAllChildren()
			local history = tbl4.History
			if #history < 2 then
				return
			end
			local n = math.max(1, history[#history])
			local v2 = nil

			for k, v3 in history do
				local vector2 = Vector2.new((k - 1) / (#history - 1) * 237, 30 - v3 / n * 28)
				local v4 = v2

				if v4 then
					v2 = vector2
					local v5 = v4
					local n2 = v2 - v5

					tbl4.New("Frame", {
						Parent = tbl4.Spark,
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromOffset((v2.X + v5.X) / 2, (v2.Y + v5.Y) / 2),
						Size = UDim2.fromOffset(n2.Magnitude + 1, 1.5),
						Rotation = math.deg(math.atan2(n2.Y, n2.X)),
						BackgroundColor3 = Color3.new(1, 1, 1),
						BorderSizePixel = 0,
					})
				else
					v2 = vector2
				end
			end

			tbl4.New("Frame", {
				Parent = tbl4.Spark,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset(v2.X, v2.Y),
				Size = UDim2.new(0, 5, 0, 5),
				BackgroundColor3 = Color3.new(1, 1, 1),
			}, { tbl4.Corner(3) })
		end,
		AddEarned = function(arg)
			tbl4.Earned = tbl4.Earned + arg
			table.insert(tbl4.History, tbl4.Earned)

			if #tbl4.History > 30 then
				table.remove(tbl4.History, 1)
			end

			tbl4.Graph()
		end,
		SetTotal = function(total)
			tbl4.Total = total
			tbl4.Labels.Total.Text = tbl4.Format(total)
		end,
		AddTotal = function(arg)
			tbl4.SetTotal(tbl4.Total + arg)
		end,
		AddKill = function()
			tbl4.Kills = tbl4.Kills + 1
			tbl4.Labels.Kills.Text = tbl4.Format(tbl4.Kills)
		end,
		SetStatus = function(text)
			tbl4.Labels.Status.Text = text
		end,
		SetTarget = function(arg)
			local labels = tbl4.Labels

			if arg then
				local target = tbl4.Target

				for k, v2 in arg do
					target[k] = v2
				end

				labels.Name.Text = target.Name or "-"
				local level = labels.Level
				local format = tbl4.Format
				local level2 = target.Level
				local v2, v3, n

				if level2 then
					v2 = level
					v3 = format
					n = level2
				else
					v2 = level
					v3 = format
					n = 0
				end

				local v4 = v3(n)
				local str

				if target.Sea then
					str = " · Sea " .. target.Sea
				else
					str = ""
				end

				v2.Text = "Lv. " .. v4 .. str
				local bounty = labels.Bounty
				local format2 = tbl4.Format
				local bounty2 = target.Bounty
				local v5, v6, n2

				if bounty2 then
					v5 = bounty
					v6 = format2
					n2 = bounty2
				else
					v5 = bounty
					v6 = format2
					n2 = 0
				end

				v5.Text = v6(n2)
				local health = labels.Health
				local round = math.round
				local health2 = target.Health
				local v7, v8, n3

				if health2 then
					v7 = health
					v8 = round
					n3 = health2
				else
					v7 = health
					v8 = round
					n3 = 0
				end

				v7.Text = v8(n3) .. "%"
				local distance = labels.Distance
				local format3 = tbl4.Format
				local distance2 = target.Distance
				local v9, v10, n4

				if distance2 then
					v9 = distance
					v10 = format3
					n4 = distance2
				else
					v9 = distance
					v10 = format3
					n4 = 0
				end

				v9.Text = v10(n4) .. " studs"
				local create = TweenService.Create
				local v11 = TweenService
				local bar = labels.Bar
				local tweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quint)
				local tbl5 = {}
				local udim2 = UDim2.fromScale
				local clamp = math.clamp
				local distance3 = target.Distance
				local v12, v13, v14, v15, v16, v17, v18, n5

				if distance3 then
					v12 = create
					v13 = v11
					v14 = bar
					v15 = tweenInfo
					v16 = tbl5
					v17 = udim2
					v18 = clamp
					n5 = distance3
				else
					v12 = create
					v13 = v11
					v14 = bar
					v15 = tweenInfo
					v16 = tbl5
					v17 = udim2
					v18 = clamp
					n5 = 0
				end

				v16.Size = v17(v18(1 - n5 / (target.MaxDistance or 3000), 0, 1), 1)
				v12(v13, v14, v15, v16):Play()

				if target.UserId and target.UserId ~= tbl4.UserId then
					tbl4.UserId = target.UserId

					task.spawn(function()
						labels.Avatar.Image = Players:GetUserThumbnailAsync(
							target.UserId,
							Enum.ThumbnailType.HeadShot,
							Enum.ThumbnailSize.Size100x100
						)
					end)
				end

				return
			end

			local v2 = tbl4
			tbl4.Target = {}
			v2.UserId = nil
			local level = labels.Level
			local bounty = labels.Bounty
			local health = labels.Health
			local distance = labels.Distance
			labels.Name.Text = "Searching..."
			level.Text = "-"
			bounty.Text = "-"
			health.Text = "-"
			distance.Text = "-"
			labels.Avatar.Image = ""
			labels.Bar.Size = UDim2.new(0, 0, 1, 0)
		end,
		Reset = function()
			local v2 = tbl4
			local v3 = tbl4
			local v4 = tbl4
			local v5 = tbl4
			local v6 = tbl4
			local now2 = os.clock()
			v2.Earned = 0
			v3.Shown = 0
			v4.Kills = 0
			v5.History = { 0 }
			v6.Session = now2
			tbl4.Labels.Kills.Text = "0"
			tbl4.Graph()
		end,
		Minimize = function()
			tbl4.Small = not tbl4.Small
			local create = TweenService.Create
			local v2 = TweenService
			local holder = tbl4.Holder
			local tweenInfo = TweenInfo.new(0.4, Enum.EasingStyle.Quint)
			local tbl5 = {}
			local udim2 = UDim2.fromOffset
			local x = tbl3.Size.X
			local n

			if tbl4.Small then
				n = 38
			else
				n = tbl3.Size.Y
			end

			tbl5.Size = udim2(x, n)
			create(v2, holder, tweenInfo, tbl5):Play()
		end,
		Destroy = function()
			local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
			TweenService:Create(
				tbl4.Sprite,
				TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
				{ Position = tbl4.Sprite.Position + UDim2.fromOffset(0, tbl3.Cell.Y) }
			):Play()
			task.wait(0.15)
			TweenService:Create(tbl4.Holder.UIScale, tweenInfo, { Scale = 0.94 }):Play()
			TweenService:Create(tbl4.Window, tweenInfo, { GroupTransparency = 1 }):Play()
			task.wait(0.3)

			for _, v2 in tbl4.Connections do
				v2:Disconnect()
			end

			tbl4.Gui:Destroy()
		end,
	}

	return tbl4
end

local v2 = fn().Create()
genv.AutoBountyUI = v2
local tweenUtility = tbl.TweenUtility

tweenUtility.FlyTo = function(goal, look, speed)
	tbl.BoatUtility.Stop()
	tweenUtility.Goal = goal
	tweenUtility.Look = look
	tweenUtility.Speed = speed
	if tweenUtility.Connection then
		return
	end
	tweenUtility.Connection = obj.RunService.RenderStepped:Connect(function(A)
		if genv.AutoBountyRun ~= now then
			local N = tweenUtility.Stop
			return N()
		end
		if tweenUtility.Goal then
			if not humanoidRootPart.Parent then
				return
			end

			if tick() < (tweenUtility.FreeUntil or 0) then
				return
			end
		else
			return
		end
		local N = tweenUtility.Goal
		local p = N - humanoidRootPart.Position
		local d = tweenUtility.Speed or p.Magnitude < 300 and 300
		local D = d or 200
		local d, Q =
			p.Magnitude < 0.05 and N or humanoidRootPart.Position + p.Unit * math.min(
				D * A,
				p.Magnitude * math.min(1, A * 25)
			),
			tweenUtility.Look
		if Q and Q.Parent and (Q.Position - d) * Vector3.new(1, 0, 1) ~= Vector3.new(0.0, 0.0, 0.0) then
			humanoidRootPart.CFrame = CFrame.lookAt(d, Vector3.new(Q.Position.X, d.Y, Q.Position.Z))
		else
			humanoidRootPart.CFrame = CFrame.new(d)
		end
		humanoidRootPart.Velocity = Vector3.new(0, 0, 0)
	end)
end

tweenUtility.Stop = function()
	tweenUtility.Goal = nil

	if tweenUtility.Connection then
		tweenUtility.Connection:Disconnect()
		tweenUtility.Connection = nil
		return
	end
end

tweenUtility.Noclip = obj.RunService.Stepped:Connect(function()
	if genv.AutoBountyRun ~= now then
		local A = tweenUtility.Noclip
		return A:Disconnect()
	end
	if not tweenUtility.Connection and not tbl.BoatUtility.Connection then
		return
	end
	local A = character
	for N, N in pairs(A:GetChildren()) do
		if N:IsA("BasePart") then
			N.CanCollide = false
		end
	end
end)
local boatUtility = tbl.BoatUtility

boatUtility.GetBoat = function()
	boatUtility.Cheapest = boatUtility.Cheapest or boatUtility.CheapestName()
	local v3, v4, v5 = pairs(workspace.Boats:GetChildren())

	for _, v8 in v3, v4, v5 do
		local flag = v8.Name == boatUtility.Cheapest
		local owner, v9, v10, v11, v12

		if flag then
			owner = v8:FindFirstChild("Owner")
		else
			owner = flag
		end

		owner = owner and v8.Owner.Value == localPlayer and v8:FindFirstChildWhichIsA("VehicleSeat", true)

		if owner then
			if owner.Position.Y > -20 then
				if (owner.Position - humanoidRootPart.Position).Magnitude < 1000 then
					return owner, v8
				end

				continue
			end

			continue
		end
	end
end

boatUtility.GetDealer = function()
	local huge = math.huge
	local position = nil

	for _, v5 in pairs({ workspace.NPCs, replicatedStorage.NPCs }) do
		local v6, v7, v8 = pairs(v5:GetChildren())

		for _, v11 in v6, v7, v8 do
			local flag = v11.Name == "Boat Dealer"
			local basePart, v12, v13, v14, v15, v16, v17, v18, v19

			if flag then
				local humanoidRootPart2 = v11:FindFirstChild("HumanoidRootPart")

				if humanoidRootPart2 then
					basePart = humanoidRootPart2
				else
					basePart = v11:FindFirstChildWhichIsA("BasePart", true)
				end
			else
				basePart = flag
			end

			if basePart and (basePart.Position - humanoidRootPart.Position).Magnitude < huge then
				huge = (basePart.Position - humanoidRootPart.Position).Magnitude
				position = basePart.Position
			end
		end
	end

	return position
end

boatUtility.CheapestName = function()
	local BoatInfo = require(replicatedStorage.Modules.BoatInfo)
	local v3 = pairs
	local getForDealer = BoatInfo.getForDealer
	local str

	if tostring(localPlayer.Team) == "Marines" then
		str = "Marine"
	else
		str = "Pirate"
	end

	local v4, v5, v6 = v3(getForDealer(str))
	local huge = math.huge
	local str2 = "Dinghy"

	for _, v9 in v4, v5, v6 do
		local v10 = BoatInfo.List[v9]

		if not v10.Unlockable then
			local v14 = v10

			if v14.RequiresFastBoat then
			elseif v14.Cost >= 1000 then
				if v14.Cost < huge then
					huge = v14.Cost
					str2 = v9
				end
			end
		end
	end

	return str2
end

boatUtility.Travel = function(arg)
	if tick() < (boatUtility.StuckUntil or 0) then
		return tweenUtility.FlyTo(arg)
	end
	local v3, v4 = boatUtility.GetBoat()

	if v3 then
		local v5 = v3
		local v6 = v4
		local v7 = v5

		if humanoid.SeatPart == v7 then
			if not boatUtility.Connection then
				local v8 = boatUtility
				local position = v7.Position
				boatUtility.CheckAt = tick()
				v8.CheckPos = position
			end

			local checkAt = boatUtility.CheckAt

			if tick() - checkAt > 2 then
				if (v7.Position - boatUtility.CheckPos).Magnitude < 100 then
					local v8 = boatUtility
					local stucks

					if tick() - (boatUtility.StuckAt or 0) < 30 then
						stucks = boatUtility.Stucks + 1
					else
						stucks = 1
					end

					v8.Stucks = stucks
					boatUtility.StuckAt = tick()
					local v9 = boatUtility
					local now2 = tick()
					local v10, v11, n

					if boatUtility.Stucks >= 3 then
						v10 = v9
						v11 = now2
						n = 30
					else
						v10 = v9
						v11 = now2
						n = 1
					end

					v10.StuckUntil = v11 + n
					return tweenUtility.FlyTo(arg)
				end

				local v8 = boatUtility
				local position = v7.Position
				boatUtility.CheckAt = tick()
				v8.CheckPos = position
			end

			return boatUtility.Sail(v7, v6, arg)
		end

		v3 = v7

		if humanoid.SeatPart then
			if humanoid.SeatPart.Parent then
				if humanoid.SeatPart then
					boatUtility.Stop()

					if v3 then
						boatUtility.DealerUntil = 0
						if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
							return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
						end
						tweenUtility.Stop()
						humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
						return v3:Sit(humanoid)
					end
				elseif v3 then
					boatUtility.DealerUntil = 0
					if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
						return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
					end
					tweenUtility.Stop()
					humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
					return v3:Sit(humanoid)
				end
			else
				humanoid.Sit = true
				task.wait(0.2)

				if humanoid.SeatPart then
					boatUtility.Stop()

					if v3 then
						boatUtility.DealerUntil = 0
						if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
							return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
						end
						tweenUtility.Stop()
						humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
						return v3:Sit(humanoid)
					end
				elseif v3 then
					boatUtility.DealerUntil = 0
					if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
						return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
					end
					tweenUtility.Stop()
					humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
					return v3:Sit(humanoid)
				end
			end
		elseif humanoid.SeatPart then
			boatUtility.Stop()

			if v3 then
				boatUtility.DealerUntil = 0
				if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
					return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
				end
				tweenUtility.Stop()
				humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
				return v3:Sit(humanoid)
			end
		elseif v3 then
			boatUtility.DealerUntil = 0
			if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
				return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
			end
			tweenUtility.Stop()
			humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
			return v3:Sit(humanoid)
		end
	elseif humanoid.SeatPart then
		if humanoid.SeatPart.Parent then
			if humanoid.SeatPart then
				boatUtility.Stop()

				if v3 then
					boatUtility.DealerUntil = 0
					if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
						return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
					end
					tweenUtility.Stop()
					humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
					return v3:Sit(humanoid)
				end
			elseif v3 then
				boatUtility.DealerUntil = 0
				if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
					return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
				end
				tweenUtility.Stop()
				humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
				return v3:Sit(humanoid)
			end
		else
			humanoid.Sit = true
			task.wait(0.2)

			if humanoid.SeatPart then
				boatUtility.Stop()

				if v3 then
					boatUtility.DealerUntil = 0
					if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
						return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
					end
					tweenUtility.Stop()
					humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
					return v3:Sit(humanoid)
				end
			elseif v3 then
				boatUtility.DealerUntil = 0
				if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
					return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
				end
				tweenUtility.Stop()
				humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
				return v3:Sit(humanoid)
			end
		end
	elseif humanoid.SeatPart then
		boatUtility.Stop()

		if v3 then
			boatUtility.DealerUntil = 0
			if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
				return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
			end
			tweenUtility.Stop()
			humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
			return v3:Sit(humanoid)
		end
	elseif v3 then
		boatUtility.DealerUntil = 0
		if (v3.Position - humanoidRootPart.Position).Magnitude > 12 then
			return tweenUtility.FlyTo(v3.Position + Vector3.new(0, 3, 0))
		end
		tweenUtility.Stop()
		humanoidRootPart.CFrame = v3.CFrame * CFrame.new(0, 2.5, 0)
		return v3:Sit(humanoid)
	end

	local flag = tick() < (boatUtility.DealerUntil or 0)
	local dealer

	if flag then
		dealer = boatUtility.Dealer

		if not dealer then
			dealer = boatUtility.GetDealer()
			if not dealer then
				return tweenUtility.FlyTo(arg)
			end
		end
	else
		dealer = boatUtility.GetDealer()
		if not dealer then
			return tweenUtility.FlyTo(arg)
		end
	end

	if tick() < (boatUtility.FailUntil or 0) then
		return tweenUtility.FlyTo(arg)
	end
	local v5

	if flag then
		v5 = dealer
	else
		if (dealer - humanoidRootPart.Position).Magnitude > (arg - humanoidRootPart.Position).Magnitude * 0.5 then
			return tweenUtility.FlyTo(arg)
		end

		if flag then
			v5 = dealer
		else
			v5 = dealer
			local v6 = boatUtility
			local v7 = boatUtility
			local dealerUntil = tick() + 30
			v6.Dealer = v5
			v7.DealerUntil = dealerUntil
		end
	end

	if (v5 - humanoidRootPart.Position).Magnitude > 10 then
		return tweenUtility.FlyTo(v5 + Vector3.new(0, 3, 0))
	end

	if tick() < (boatUtility.BuyUntil or 0) then
		return
	end
	boatUtility.BuyUntil = tick() + 5

	if replicatedStorage.Remotes.CommF_:InvokeServer("BuyBoat", boatUtility.CheapestName()) ~= 1 then
		local v6 = boatUtility
		boatUtility.FailUntil = tick() + 60
		v6.DealerUntil = 0
	end
end

boatUtility.Sail = function(seat, arg, goal)
	boatUtility.Goal = goal
	boatUtility.Seat = seat
	if boatUtility.Connection then
		return
	end
	tweenUtility.Stop()

	for _, descendant in pairs(arg:GetDescendants()) do
		if descendant:IsA("BasePart") then
			descendant.CanCollide = false
		end
	end

	boatUtility.Connection = obj.RunService.Heartbeat:Connect(function(A)
		if genv.AutoBountyRun ~= now then
			local N = boatUtility.Stop
			return N()
		elseif seat.Parent then
			if humanoid.SeatPart ~= seat then
				local N = boatUtility.Stop
				return N()
			end
		else
			local N = boatUtility.Stop
			return N()
		end
		if seat:FindFirstChildOfClass("BodyVelocity") then
			seat:FindFirstChildOfClass("BodyVelocity").MaxForce = Vector3.new(1 / 0, 1 / 0, 1 / 0)
		end
		if seat:FindFirstChildOfClass("BodyPosition") then
			seat:FindFirstChildOfClass("BodyPosition").MaxForce = Vector3.new(0, 0, 0)
		end
		local N = seat.Position
		local p = Vector3.new(boatUtility.Goal.X - N.X, 0, boatUtility.Goal.Z - N.Z)
		if p.Magnitude < 20 then
			return
		end
		local b = Vector3.new(N.X, N.Y + math.clamp(160 - N.Y, -200 * A, 200 * A), N.Z)
			+ p.Unit * math.min(p.Magnitude, 450 * A)
		seat.CFrame = CFrame.lookAt(b, b + p.Unit)
		seat.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
		seat.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
	end)
end

boatUtility.Stop = function()
	local seat

	if boatUtility.Connection then
		boatUtility.Connection:Disconnect()
		boatUtility.Connection = nil
		seat = boatUtility.Seat
	else
		seat = boatUtility.Seat
	end

	if seat and seat.Parent then
		local bodyVelocity = seat:FindFirstChildOfClass("BodyVelocity")

		if bodyVelocity then
			bodyVelocity.Velocity = Vector3.zero
		end

		seat.AssemblyLinearVelocity = Vector3.zero
	end

	boatUtility.Seat = nil

	if humanoid.SeatPart then
		local seatWeld = humanoid.SeatPart:FindFirstChild("SeatWeld")

		if seatWeld then
			seatWeld:Destroy()
		end

		humanoid.Sit = false
		return
	end
end

local gravityUtility = tbl.GravityUtility

gravityUtility.GetRemote = function(arg)
	for _, child in pairs(arg:GetChildren()) do
		if child.Name == "" then
			return arg:FindFirstChild("RemoteFunction")
		end
	end

	local tbl3 = {}

	for _, v3 in pairs({ localPlayer.Backpack, character }) do
		for _, child in pairs(v3:GetChildren()) do
			if child:IsA("Tool") then
				table.insert(tbl3, child)
			end
		end
	end

	local v3, v4, v5 = pairs(humanoid:GetChildren())

	for _, v8 in v3, v4, v5 do
		local flag = v8.Name == ""
		local isRemoteFunction, v9, v10, v11, v12

		if flag then
			isRemoteFunction = v8:IsA("RemoteFunction")
		else
			isRemoteFunction = flag
		end

		if isRemoteFunction then
			local num = tonumber(v8:GetDebugId(0))
			local v17, v18, v19 = pairs(tbl3)

			local v23 = num
			local n3 = -1
			local v24 = nil

			for _, v31 in v17, v18, v19 do
				local v32 = v23
				local v33 = n3
				local v34 = v24
				local v35 = v32
				local num2 = tonumber(v31:GetDebugId(0))

				if num2 < v35 then
					local v36 = v33

					v23 = v35
					local v43 = num2
					local v44 = v36

					if v43 > v44 then
						n3 = v43
						v24 = v31
					else
						local v53 = v34
						n3 = v44
						v24 = v53
					end
				else
					local v36 = v33
					local v37 = v34
					v23 = v35
					n3 = v36
					v24 = v37
				end
			end

			local v31 = v24

			if v31 == arg then
				return v8
			end

			continue
		end
	end
end

gravityUtility.Locked = function()
	for _, v3 in pairs({ localPlayer.Backpack, character }) do
		for _, child in pairs(v3:GetChildren()) do
			if tostring(child:GetAttribute("Locks")):find("GravityFlight") then
				return true
			end
		end
	end
end

gravityUtility.Owned = function()
	local gravityGravity = localPlayer.Backpack:FindFirstChild("Gravity-Gravity")

	if gravityGravity then
		if gravityGravity:FindFirstChild("Level") and gravityGravity.Level.Value >= 100 then
			return gravityGravity
		end
	else
		gravityGravity = character:FindFirstChild("Gravity-Gravity")

		if gravityGravity and gravityGravity:FindFirstChild("Level") and gravityGravity.Level.Value >= 100 then
			return gravityGravity
		end
	end
end

gravityUtility.Ready = function()
	if tick() >= (gravityUtility.NextAt or 0) then
		return gravityUtility.Owned()
	end
end

gravityUtility.Teleport = function(arg, arg2)
	local v3 = gravityUtility.GetRemote(arg)

	if v3 then
		tweenUtility.Stop()
		boatUtility.Stop()

		if arg.Parent ~= character then
			humanoid:EquipTool(arg)
			task.wait(0.5)
		end

		local now2 = tick()
		local position = humanoidRootPart.Position
		pcall(v3.InvokeServer, v3, "F", true, CFrame.new(arg2), arg2, true)
		local v4 = gravityUtility
		local now3 = tick()
		local v5, v6, n

		if tick() - now2 < 0.3 then
			v5 = v4
			v6 = now3
			n = 1
		else
			local v7 = position
			v5 = v4
			v6 = now3

			if (humanoidRootPart.Position - v7).Magnitude < 300 then
				n = 1
			else
				n = 8
			end
		end

		v5.NextAt = v6 + n

		for i = 1, 8 do
			task.wait(0.25)

			if gravityUtility.Locked() then
				if arg.Parent ~= character then
					humanoid:EquipTool(arg)
				end

				pcall(v3.InvokeServer, v3, "F", humanoidRootPart.CFrame)
				continue
			end

			break
		end

		tweenUtility.FlyTo(humanoidRootPart.Position)
		return
	end

	gravityUtility.NextAt = tick() + 30
end

local hopUtility = tbl.HopUtility

hopUtility.AtRisk = function()
	local inCombat = localPlayer.PlayerGui.Main.BottomHUDList.InCombat
	return inCombat.Visible and inCombat.Text:find("risk")
end

hopUtility.Hop = function()
	if hopUtility.AtRisk() then
		return v2.SetStatus("At Risk")
	end

	if tick() < (hopUtility.HopUntil or 0) then
		return
	end
	hopUtility.HopUntil = tick() + 30

	local ok, result = pcall(function()
		return obj.HttpService:JSONDecode(request({
			Url = "https://games.roblox.com/v1/games/"
				.. game.PlaceId
				.. "/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true",
			Method = "GET",
		}).Body)
	end)

	local tbl3 = {}
	local v3 = pairs
	local v4, v5, tbl4

	if ok then
		local v6 = result
		local v7 = tbl3
		local v8 = v3
		local data2 = v6.data

		if data2 then
			v4 = v7
			v5 = v8
			tbl4 = data2
		else
			v4 = v7
			v5 = v8
			tbl4 = {}
		end
	else
		v4 = tbl3
		v5 = v3
		tbl4 = {}
	end

	for _, v6 in v5(tbl4) do
		if v6.id ~= game.JobId and v6.playing < v6.maxPlayers then
			table.insert(v4, v6.id)
		end
	end

	if #v4 == 0 then
		return
	end
	local tbl5 = { table.unpack(v4, 1, math.min(#v4, 5)) }
	replicatedStorage.__ServerBrowser:InvokeServer("teleport", tbl5[math.random(#tbl5)])
end

tbl.TargetUtility.TeamCheck = function(arg)
	local str = tostring(localPlayer.Team)

	if not arg then
		return false
	end

	if not arg.Team then
		return false
	end

	if str == "Marines" and tostring(arg.Team) == str then
		return false
	end

	return true
end

tbl.TargetUtility.OutsideSafeZone = function(arg)
	if arg:GetAttribute("IslandRaiding") == true then
		return false
	end

	if arg.Character and arg.Character:GetAttribute("InCombat") then
		return true
	end

	if arg:GetAttribute("InSafeZone") == true then
		return false
	end
	local humanoidRootPart2 = arg.Character and arg.Character:FindFirstChild("HumanoidRootPart")
	local safeZones = workspace._WorldOrigin:FindFirstChild("SafeZones")

	if not humanoidRootPart2 then
		return true
	end

	if not safeZones then
		return true
	end

	local v3, v4, v5 = pairs(safeZones:GetChildren())

	for _, v8 in v3, v4, v5 do
		local specialMesh = v8:FindFirstChildOfClass("SpecialMesh")

		if specialMesh then
			local v9 = humanoidRootPart2

			local v13 = specialMesh
			local v14 = v9

			if (v14.Position - v8.Position).Magnitude < v8.Size.X * v13.Scale.X / 2 + 30 then
				return false
			end
			humanoidRootPart2 = v14
		end
	end

	return true
end

tbl.TargetUtility.Alive = function(arg)
	return arg
		and arg.Parent
		and arg:FindFirstChild("Humanoid")
		and arg.Humanoid.Health >= 0.36
		and arg:FindFirstChild("HumanoidRootPart")
end

tbl.TargetUtility.PvpDisabled = function(arg)
	local flag = not arg

	if arg then
		flag = arg:GetAttribute("PvpDisabled") and arg:GetAttribute("PvpDisabled") == true
	end

	return flag
end

tbl.TargetUtility.RaceV4Enabled = function(arg)
	return arg and arg:FindFirstChild("RaceTransformed") and arg.RaceTransformed.Value
end

tbl.TargetUtility.GetEnemies = function()
	local tbl3 = {}
	local v3 = pairs
	local players2 = players:GetPlayers()

	for _, v4 in v3(players2) do
		if
			v4 ~= localPlayer
			and v4.Character
			and tbl.TargetUtility.Alive(v4.Character)
			and tbl.TargetUtility.TeamCheck(v4)
			and not tbl.TargetUtility.PvpDisabled(v4)
		then
			table.insert(tbl3, v4)
		end
	end

	return tbl3
end

tbl.TargetUtility.NearbyV4 = function(arg, arg2)
	local v3, v4, v5 = pairs(players:GetPlayers())

	for _, v8 in v3, v4, v5 do
		if v8 ~= localPlayer then
			local humanoidRootPart2 = tbl.TargetUtility.TeamCheck(v8)

			humanoidRootPart2 = humanoidRootPart2 and v8.Character and v8.Character:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart2 then
				local position = humanoidRootPart2.Position
				local v16, position2, v17, v18, v19, v20

				if arg then
					v16 = position
					position2 = arg
				else
					v16 = position

					position2 = humanoidRootPart.Position
				end

				local magnitude = (v16 - position2).Magnitude
				local v21, n3

				if arg2 then
					v21 = magnitude
					n3 = arg2
				else
					v21 = magnitude

					n3 = 250
				end

				if v21 <= n3 then
					if tbl.TargetUtility.RaceV4Enabled(v8.Character) then
						return humanoidRootPart2
					end

					continue
				end

				continue
			end
		end
	end
end

local IsTransformed = require(replicatedStorage.Util.IsTransformed)

tbl.TargetUtility.OnEventIsland = function(arg, arg2)
	local targetUtility = tbl.TargetUtility

	if tick() - (targetUtility.IslandsAt or 0) > 2 then
		targetUtility.IslandsAt = tick()
		targetUtility.Islands = {}
		local v3, v4, v5 = pairs(workspace._WorldOrigin.Locations:GetChildren())

		for _, v8 in v3, v4, v5 do
			local specialMesh = v8:FindFirstChildOfClass("SpecialMesh")
			local pos = v8.Name:find("Prehistoric")
			local pos2, v9, v10, v11, v12, v13

			if pos then
				pos2 = pos
				v9 = specialMesh
			else
				pos2 = v8.Name:find("Kitsune")
				v9 = specialMesh
			end

			local pos3, v14, v15, v16, v17

			if v9 then
				if pos2 then
					pos3 = pos2
				else
					pos3 = v8.Name:find("Mirage")
				end

				pos3 = pos3 or v8.Name:find("Mystic")
			else
				pos3 = v9
			end

			if pos3 then
				local insert = table.insert
				local islands = targetUtility.Islands
				local tbl3 = {}
				local position = v8.Position
				local n3 = v8.Size.X * v9.Scale.X / 2
				local v22, v23, v24, v25, v26, str, v27, v28, v29, v30

				if pos2 then
					v22 = insert
					v23 = islands
					v24 = tbl3
					v25 = position
					v26 = n3

					str = "Lethal"
				else
					local v31 = pos2

					v22 = insert
					v23 = islands
					v24 = tbl3
					v25 = position
					v26 = n3
					str = v31
				end

				if not str then
					str = "Event"
				end

				v24[1] = v25
				v24[2] = v26
				v24[3] = str
				v22(v23, v24)
			end
		end

		local v8, v9, v10 = pairs({ "MirageIsland", "MysticIsland", "PrehistoricIsland", "KitsuneIsland" })

		for _, v13 in v8, v9, v10 do
			local v14 = workspace.Map:FindFirstChild(v13)

			if v14 then
				local v18 = v14

				if v18:FindFirstChildWhichIsA("BasePart", true) then
					local boundingBox, v23 = v18:GetBoundingBox()
					local insert = table.insert
					local islands = targetUtility.Islands
					local tbl3 = {}
					local position = boundingBox.Position
					local n5 = math.max(v23.X, v23.Z) / 2 + 300
					local flag = v13 == "PrehistoricIsland"
					local v24, flag2, v25, v26, v27, v28

					if flag then
						v24 = n5
						flag2 = flag
					else
						v24 = n5
						flag2 = v13 == "KitsuneIsland"
					end

					if flag2 then
						flag2 = "Lethal"
					end

					if not flag2 then
						flag2 = "Event"
					end

					tbl3[1] = position
					tbl3[2] = v24
					tbl3[3] = flag2
					insert(islands, tbl3)
				end
			end
		end

		local v13 = pairs
		local children

		if workspace:FindFirstChild("SeaBeasts") then
			children = workspace.SeaBeasts:GetChildren() or {}
		else
			children = {}
		end

		local v14, v15, v16 = v13(children)

		for _, v19 in v14, v15, v16 do
			local humanoidRootPart2 = v19:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart2 then
				local v23 = humanoidRootPart2

				local insert = table.insert
				local islands = targetUtility.Islands
				local tbl3 = {}
				local position = v23.Position
				local pos = v19.Name:find("Leviathan")
				local v28, v29, v30, v31, str, v32, v33, v34, v35

				if pos then
					v28 = insert
					v29 = islands
					v30 = tbl3
					v31 = position

					str = "Lethal"
				else
					v28 = insert
					v29 = islands
					v30 = tbl3
					v31 = position
					str = pos
				end

				str = str or "Sea"
				v30[1] = v31
				v30[2] = 1500
				v30[3] = str
				v28(v29, v30)
			end
		end
	end

	for _, island in pairs(targetUtility.Islands) do
		if island[3] == arg2 and (arg - island[1]).Magnitude < island[2] then
			return true
		end
	end
end

tbl.TargetUtility.CanTarget = function(arg)
	if not arg.Character then
		return false
	end

	if not tbl.TargetUtility.Alive(arg.Character) then
		return false
	end

	local settings = genv.ConfigAutoBounty.Settings

	if settings.SkipSeaEvent and arg.Character.Humanoid.Sit then
		return false
	end

	if settings.SkipRaceV4 then
		if tbl.TargetUtility.RaceV4Enabled(arg.Character) then
			return false
		end

		if tbl.TargetUtility.NearbyV4(arg.Character.HumanoidRootPart.Position, 400) then
			return false
		end
	end

	local position = arg.Character.HumanoidRootPart.Position
	if position.Y < -500 then
		return false
	end

	if tbl.TargetUtility.OnEventIsland(position, "Lethal") then
		return false
	end
	local v3

	if settings.InstantTP then
		if not tbl.GravityUtility.Owned() then
			if tbl.TargetUtility.OnEventIsland(position, "Event") then
				return false
			end

			if settings.SkipSeaEvent then
				v3 = position
				local attribute = arg:GetAttribute("DangerLevel") or 0
				if attribute > 1 then
					return false
				end

				if arg:GetAttribute("InDangerZone") then
					return false
				end
				local attribute2 = arg:GetAttribute("DistanceFromIslands") or 0
				if attribute2 > 300 then
					return false
				end

				if tbl.TargetUtility.OnEventIsland(v3, "Sea") then
					return false
				end
			end
		end
	else
		if tbl.TargetUtility.OnEventIsland(position, "Event") then
			return false
		end

		if settings.SkipSeaEvent then
			v3 = position
			if (arg:GetAttribute("DangerLevel") or 0) > 1 then
				return false
			end

			if arg:GetAttribute("InDangerZone") then
				return false
			end

			if (arg:GetAttribute("DistanceFromIslands") or 0) > 300 then
				return false
			end

			if tbl.TargetUtility.OnEventIsland(v3, "Sea") then
				return false
			end
		end
	end

	if arg.Data.Level.Value < localPlayer.Data.Level.Value * 0.75 then
		return false
	end
	local flag = tbl.TargetUtility.OutsideSafeZone(arg)

	if flag then
		local v4 = tbl.TargetUtility.PvpDisabled(arg)
		local flag2 = not v4

		if v4 then
			flag = flag2
		else
			local v5 = IsTransformed(arg, true)
			local flag3 = not v5

			if v5 then
				flag = flag3
			else
				local v6 = tbl.StateUtility.Blacklist[arg]
				local flag4 = not v6

				if v6 then
					flag = flag4
				else
					flag = not tbl.StateUtility.Dangerous[tostring(arg.UserId)]
				end
			end
		end
	end

	return flag
end

tbl.TargetUtility.PickNearest = function()
	local target = tbl.TargetUtility.Target

	if
		target
		and target:FindFirstChild("Humanoid")
		and target.Humanoid.Health <= 0
		and players:FindFirstChild(target.Name)
	then
		tbl.StateUtility.Blacklist[players[target.Name]] = true
	end

	local v3, v4, v5 = pairs(tbl.TargetUtility.GetEnemies())
	local huge = math.huge
	local character2 = nil

	for _, v6 in v3, v4, v5 do
		if tbl.TargetUtility.CanTarget(v6) then
			local magnitude = (v6.Character.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude

			if magnitude <= huge then
				huge = magnitude
				character2 = v6.Character
			end
		end
	end

	tbl.TargetUtility.Target = character2
	return character2
end

local mouse = localPlayer:GetMouse()
local reShootGunEvent = replicatedStorage.Modules.Net:WaitForChild("RE/ShootGunEvent")

tbl.AimUtility.TargetInRange = function()
	if genv.AutoBountyRun == now then
		local target = tbl.TargetUtility.Target

		if target then
			local humanoidRootPart2 = target:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart2 and (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude < 200 then
				return target
			end
		end

		return
	end
end

tbl.AimUtility.Velocity = Vector3.zero

tbl.AimUtility.Predict = function(arg)
	local velocity = tbl.AimUtility.Velocity
	local position = arg.HumanoidRootPart.Position
	if (position - humanoidRootPart.Position).Magnitude < 30 then
		return position
	end
	local v3 = velocity
	local v4 = position
	local n = Vector3.new(v3.X, v3.Y * 0.5, v3.Z) * (localPlayer:GetNetworkPing() + 0.1)
	local n2

	if n.Magnitude > 20 then
		n2 = n.Unit * 20
	else
		n2 = n
	end

	return v4 + n2
end

tbl.AimUtility.Connection = obj.RunService.Heartbeat:Connect(function(A)
	local A = tbl.AimUtility
	if genv.AutoBountyRun ~= now then
		return A.Connection:Disconnect()
	end
	local p = tbl.TargetUtility.Target
	local N = p and (p:FindFirstChild("HumanoidRootPart"))
	if if N then N ~= A.Part else not N then
		A.Part, A.Last, A.LastAt, A.Velocity = N, N and N.Position, tick(), Vector3.new(0.0, 0.0, 0.0)
		return
	end
	if tick() - A.LastAt < 0.15 then
		return
	end
	local l = (N.Position - A.Last) / (tick() - A.LastAt)
	local b = (l * Vector3.new(1, 0, 1)).Magnitude > 450 and not p.Humanoid.SeatPart
	A.Fast = b and (A.Fast or 0) + 1 or 0
	A.Velocity = A.Fast >= 3 and Vector3.new(0.0, 0.0, 0.0) or b and A.Velocity or A.Velocity:Lerp(l, 0.5)
	A.Last, A.LastAt = N.Position, tick()
end)
tbl.AimUtility.FacingCFrame = function(arg)
	if (arg - humanoidRootPart.Position).Magnitude < 1 then
		return CFrame.new(arg)
	end
	return CFrame.lookAt(arg, arg + (arg - humanoidRootPart.Position).Unit)
end

local espUtility = tbl.EspUtility
local v3 = pairs
local autoBountyEsp = genv.AutoBountyEsp
local v4, tbl3

if autoBountyEsp then
	v4 = v3
	tbl3 = autoBountyEsp
else
	v4 = v3
	tbl3 = {}
end

for _, v5 in v4(tbl3) do
	pcall(v5.Destroy, v5)
end

espUtility.Highlight = Instance.new("Highlight")
espUtility.Highlight.FillColor = Color3.new(1, 0.23529411852359772, 0.23529411852359772)
espUtility.Highlight.FillTransparency = 0.6
espUtility.Highlight.OutlineColor = Color3.new(1, 1, 1)
espUtility.Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
espUtility.Highlight.Parent = workspace.CurrentCamera
espUtility.Info = Drawing.new("Text")
local info = espUtility.Info
local info2 = espUtility.Info
local info3 = espUtility.Info
espUtility.Info.Center = true
info.Outline = true
info2.Size = 15
info3.Color = Color3.new(1, 1, 1)
espUtility.Line = Drawing.new("Line")
local line = espUtility.Line
espUtility.Line.Thickness = 1.5
line.Color = Color3.new(1, 0.23529411852359772, 0.23529411852359772)
espUtility.Aim = Drawing.new("Circle")
local aim = espUtility.Aim
local aim2 = espUtility.Aim
espUtility.Aim.Radius = 6
aim.Thickness = 1.5
aim2.Color = Color3.new(1, 0.23529411852359772, 0.23529411852359772)
genv.AutoBountyEsp = { espUtility.Highlight, espUtility.Info, espUtility.Line, espUtility.Aim }

espUtility.Spectate = function(arg, wanted)
	if wanted == espUtility.Wanted then
		if arg.CameraSubject == wanted then
			return
		end

		if espUtility.Moving then
			return
		end
	else
		local v5 = espUtility
		local v6 = espUtility
		local now2 = tick()
		v5.Wanted = wanted
		v6.WantedAt = now2
		if arg.CameraSubject == wanted then
			return
		end

		if espUtility.Moving then
			return
		end
	end

	if espUtility.Subject == wanted then
		arg.CameraSubject = wanted
		return
	end
	local wantedAt = espUtility.WantedAt
	local n = tick() - wantedAt
	local flag

	if wanted == humanoid then
		flag = n < 2
	else
		flag = n < 0.5
	end

	if flag then
		return
	end

	if wanted.Parent then
		local humanoidRootPart2 = wanted.Parent:FindFirstChild("HumanoidRootPart")

		if humanoidRootPart2 then
			local now2 = tick()
			local position = arg.Focus.Position
			local n2 = arg.CFrame.Position - position
			local n3 = math.max(n2.Magnitude, 5)
			local cameraMaxZoomDistance = localPlayer.CameraMaxZoomDistance
			local n4 = math.max((humanoidRootPart2.Position - position).Magnitude, 1)

			local function fn2(arg2)
				local log = math.log
				return math.sign(arg2) * log(math.abs(arg2) + math.sqrt(arg2 * arg2 + 1))
			end

			local n5 = -fn2((cameraMaxZoomDistance ^ 2 - n3 ^ 2 + n4 ^ 2) / 2 * n3 * n4)
			local n6 = -fn2((cameraMaxZoomDistance ^ 2 - n3 ^ 2 - n4 ^ 2) / 2 * cameraMaxZoomDistance * n4)
			local n7 = math.clamp(1.5 + (n6 - n5) * 0.25, 2.5, 5)
			local unit, cameraMinZoomDistance, str, raycastParams

			if (n2 * Vector3.new(1, 0, 1)).Magnitude > 0.1 then
				unit = (n2 * Vector3.new(1, 0, 1)).Unit or Vector3.new(0, 0, 1)
			else
				unit = Vector3.new(0, 0, 1)
				cameraMinZoomDistance = localPlayer.CameraMinZoomDistance
				str = "AutoBountySpectate" .. now
				raycastParams = RaycastParams.new()
				raycastParams.FilterDescendantsInstances = { character, humanoidRootPart2.Parent }
				raycastParams.RespectCanCollide = true
				espUtility.Moving = true
				localPlayer.CameraMinZoomDistance = cameraMaxZoomDistance
				obj.RunService:BindToRenderStep(str, Enum.RenderPriority.Camera.Value + 1, function()
					local A = humanoidRootPart2.Parent
							and genv.AutoBountyRun == now
							and math.min((tick() - now2) / n7, 1)
						or 1
					local b = 1 - (1 - A ^ 1.5) ^ 3
					local d = n5 + (n6 - n5) * b
					local Q, L, X =
						6000 * math.tanh(n3 * math.cosh(n5) / math.cosh(d) / 6000),
						position:Lerp(
							humanoidRootPart2.Position + Vector3.new(0, 1.5, 0),
							n3 * math.cosh(n5) * (math.tanh(d) - math.tanh(n5)) / n4
						),
						math.clamp((A - 0.45) / 0.55, 0, 1)
					d = CFrame.Angles(0, 6.283185307179586 * X * X * (3 - 2 * X), 0)
					X = d:VectorToWorldSpace(
						n2.Unit:Lerp(
							Vector3.new(0.0, 1.0, 0.0),
							0.9 * math.max(1 - (n3 + (cameraMaxZoomDistance - n3) * b) / Q, 0)
						).Unit
					)
					b = A > 0.7 and workspace:Raycast(L, X * Q, raycastParams)
					Q = if b then math.max((b.Position - L).Magnitude - 1, 5) else Q
					arg.CFrame = CFrame.lookAt(
						L + X * Q,
						L,
						Vector3.new(0.0, 1.0, 0.0):Lerp(-d:VectorToWorldSpace(unit), math.abs(X.Y) ^ 4)
					)
					if A < 1 then
						return
					end
					obj.RunService:UnbindFromRenderStep(str)
					arg.CameraSubject = genv.AutoBountyRun == now and wanted or humanoid
					localPlayer.CameraMinZoomDistance = cameraMinZoomDistance
					espUtility.Subject = wanted
					espUtility.Moving = false
				end)
				return
			end

			cameraMinZoomDistance = localPlayer.CameraMinZoomDistance
			str = "AutoBountySpectate" .. now
			raycastParams = RaycastParams.new()
			raycastParams.FilterDescendantsInstances = { character, humanoidRootPart2.Parent }
			raycastParams.RespectCanCollide = true
			espUtility.Moving = true
			localPlayer.CameraMinZoomDistance = cameraMaxZoomDistance
			obj.RunService:BindToRenderStep(str, Enum.RenderPriority.Camera.Value + 1, function()
				local A = humanoidRootPart2.Parent and genv.AutoBountyRun == now and math.min((tick() - now2) / n7, 1)
					or 1
				local b = 1 - (1 - A ^ 1.5) ^ 3
				local d = n5 + (n6 - n5) * b
				local Q, L, X =
					6000 * math.tanh(n3 * math.cosh(n5) / math.cosh(d) / 6000),
					position:Lerp(
						humanoidRootPart2.Position + Vector3.new(0, 1.5, 0),
						n3 * math.cosh(n5) * (math.tanh(d) - math.tanh(n5)) / n4
					),
					math.clamp((A - 0.45) / 0.55, 0, 1)
				d = CFrame.Angles(0, 6.283185307179586 * X * X * (3 - 2 * X), 0)
				X = d:VectorToWorldSpace(
					n2.Unit:Lerp(
						Vector3.new(0.0, 1.0, 0.0),
						0.9 * math.max(1 - (n3 + (cameraMaxZoomDistance - n3) * b) / Q, 0)
					).Unit
				)
				b = A > 0.7 and workspace:Raycast(L, X * Q, raycastParams)
				Q = if b then math.max((b.Position - L).Magnitude - 1, 5) else Q
				arg.CFrame = CFrame.lookAt(
					L + X * Q,
					L,
					Vector3.new(0.0, 1.0, 0.0):Lerp(-d:VectorToWorldSpace(unit), math.abs(X.Y) ^ 4)
				)
				if A < 1 then
					return
				end
				obj.RunService:UnbindFromRenderStep(str)
				arg.CameraSubject = genv.AutoBountyRun == now and wanted or humanoid
				localPlayer.CameraMinZoomDistance = cameraMinZoomDistance
				espUtility.Subject = wanted
				espUtility.Moving = false
			end)
			return
		end
	end
end

espUtility.Connection = obj.RunService.RenderStepped:Connect(function()
	local A = workspace.CurrentCamera
	if genv.AutoBountyRun ~= now then
		A.CameraType = Enum.CameraType.Custom
		A.CameraSubject = humanoid
		local N = espUtility.Connection
		return N:Disconnect()
	end
	local N = tbl.TargetUtility.Target
	local l = N and (N:FindFirstChild("HumanoidRootPart"))
	local U = l and (players:GetPlayerFromCharacter(N))
	espUtility.Highlight.Adornee = U and N
	local Q = genv.ConfigAutoBounty.Settings.SpectateTarget and U and N.Humanoid or humanoid
	espUtility.Spectate(A, Q)
	local p, b = A:WorldToViewportPoint(l and l.Position + Vector3.new(0, 4, 0) or Vector3.new(0.0, 0.0, 0.0))
	espUtility.Info.Visible = U and b and p.Z > 0 or false
	if espUtility.Info.Visible then
		espUtility.Info.Position = Vector2.new(p.X, p.Y - 18)
		espUtility.Info.Text = string.format(
			"%s | %d%% | %d",
			U.DisplayName,
			N.Humanoid.Health / N.Humanoid.MaxHealth * 100,
			(l.Position - humanoidRootPart.Position).Magnitude
		)
	end
	p = tbl.AimUtility.TargetInRange()
	b, Q =
		p and A:WorldToViewportPoint(humanoidRootPart.Position), p and A:WorldToViewportPoint(tbl.AimUtility.Predict(N))
	espUtility.Line.Visible = p and b.Z > 0 and Q.Z > 0 or false
	espUtility.Aim.Visible = espUtility.Line.Visible
	if not espUtility.Line.Visible then
		return
	end
	espUtility.Line.From, espUtility.Line.To = Vector2.new(b.X, b.Y), Vector2.new(Q.X, Q.Y)
	espUtility.Aim.Position = espUtility.Line.To
end)
genv.AutoBountyHooks = genv.AutoBountyHooks or {}
local autoBountyHooks = genv.AutoBountyHooks
autoBountyHooks.Index = function(A, b)
	local d = b == "Hit" and A == mouse and not checkcaller() and tbl.AimUtility.TargetInRange()
	if d then
		local N, D = tbl.AimUtility.FacingCFrame, tbl.AimUtility
		return N(D.Predict(d))
	end
	d = autoBountyHooks.OldIndex
	return d(A, b)
end
autoBountyHooks.Namecall = function(A, ...)
	local b = getnamecallmethod()
	if checkcaller() then
		local d = autoBountyHooks.OldNamecall
		return d(A, ...)
	end
	if b ~= "FireServer" then
		local d = autoBountyHooks.OldNamecall
		return d(A, ...)
	end
	b = A == reShootGunEvent or A.Parent and A.Parent.ClassName == "Tool"
	local d = b and tbl.AimUtility.TargetInRange()
	if d and A == reShootGunEvent then
		b = autoBountyHooks.OldNamecall
		return b(A, d.HumanoidRootPart.Position, { d.HumanoidRootPart })
	end
	if d then
		local p, D = ..., tbl.AimUtility.Predict(d)
		if typeof(p) == "Vector3" then
			b = autoBountyHooks.OldNamecall
			return b(A, D)
		end
		if typeof(p) == "CFrame" then
			local p, d = autoBountyHooks.OldNamecall, tbl.AimUtility
			return p(A, d.FacingCFrame(D))
		end
	end
	b = autoBountyHooks.OldNamecall
	return b(A, ...)
end

if not autoBountyHooks.OldIndex then
	autoBountyHooks.OldIndex = hookmetamethod(
		game,
		"__index",
		newcclosure(function(A, p)
			local l = autoBountyHooks.Index
			return l(A, p)
		end)
	)
	autoBountyHooks.OldNamecall = hookmetamethod(
		game,
		"__namecall",
		newcclosure(function(A, ...)
			local p = autoBountyHooks.Namecall
			return p(A, ...)
		end)
	)
end

autoBountyHooks.AimHit = function()
	local v5 = tbl.AimUtility.TargetInRange()
	local mouseHit

	if v5 then
		mouseHit = tbl.AimUtility.FacingCFrame(tbl.AimUtility.Predict(v5)) or autoBountyHooks.MouseHit
	else
		mouseHit = autoBountyHooks.MouseHit
		return mouseHit
	end

	return mouseHit
end

if not autoBountyHooks.MouseHit then
	local Mouse = require(replicatedStorage.Mouse)
	local v5 = getrawmetatable(Mouse)
	local index = v5.__index
	autoBountyHooks.MouseHit = rawget(Mouse, "Hit")
	rawset(Mouse, "Hit", nil)
	v5.__newindex = function(A, p, l)
		if p == "Hit" then
			autoBountyHooks.MouseHit = l
			return
		end
		rawset(A, p, l)
	end
	v5.__index = function(A, l)
		if l ~= "Hit" then
			return index(A, l)
		end

		local b = autoBountyHooks.AimHit
		return b()
	end
end

local Receiver = require(replicatedStorage.Effect.Receiver)
genv.AutoBountyHandle = genv.AutoBountyHandle or Receiver.handleClientEvent

Receiver.handleClientEvent = function(arg, arg2, arg3, arg4)
	if genv.AutoBountyRun == now then
		return
	end
	return genv.AutoBountyHandle(arg, arg2, arg3, arg4)
end

for _, v5 in pairs(getconnections(replicatedStorage.Effect.Bindable.Event)) do
	v5:Disable()
end

task.spawn(function()
	while task.wait(1) do
		if genv.AutoBountyRun == now then
			if not character:FindFirstChild("AntiMover") then
				local folder = Instance.new("Folder")
				folder.Name = "AntiMover"
				folder.Parent = character
			end

			lighting.FogEnd = 1000000
			local lightingLayers = lighting:FindFirstChild("LightingLayers")

			if lightingLayers then
				for _, child in pairs(lightingLayers:GetChildren()) do
					if child:GetAttribute("Intensity") then
						child:SetAttribute("Intensity", 0)
					end
				end
			end

			continue
		end

		break
	end
end)

task.spawn(function()
	while task.wait(1) do
		if genv.AutoBountyRun == now then
			local target = tbl.TargetUtility.Target
			local flag = target
				and target:FindFirstChild("HumanoidRootPart")
				and (target.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude < 300

			if not character:FindFirstChild("HasBuso") then
				pcall(replicatedStorage.Remotes.CommF_.InvokeServer, replicatedStorage.Remotes.CommF_, "Buso")
			end

			if localPlayer:GetAttribute("PvpDisabled") then
				replicatedStorage.Remotes.CommF_:InvokeServer("EnablePvp")
			end

			if flag then
				local om = require(replicatedStorage.Global).OM

				if om and not localPlayer:GetAttribute("KenActive") then
					om:setActive(true)
					replicatedStorage.Remotes.CommE:FireServer("Ken", true)
				end

				if genv.ConfigAutoBounty.Settings.AutoTurnV3 then
					replicatedStorage.Remotes.CommE:FireServer("ActivateAbility")
				end

				local raceEnergy = character:FindFirstChild("RaceEnergy")
				local raceTransformed = character:FindFirstChild("RaceTransformed")
				local awakening = localPlayer.Backpack:FindFirstChild("Awakening")
					or character:FindFirstChild("Awakening")

				if genv.ConfigAutoBounty.Settings.AutoTurnV4 and raceEnergy and raceEnergy.Value >= 1 then
					local v5 = awakening

					if raceTransformed and not raceTransformed.Value and v5 and v5:FindFirstChild("RemoteFunction") then
						task.spawn(pcall, v5.RemoteFunction.InvokeServer, v5.RemoteFunction, true)
					end
				end
			end

			continue
		end

		break
	end
end)

local stateUtility = tbl.StateUtility

stateUtility.MarkDangerous = function(arg)
	if arg then
		stateUtility.Blacklist[arg] = true
		stateUtility.Dangerous[tostring(arg.UserId)] = true
		writefile("AutoBountyDangerous.json", obj.HttpService:JSONEncode(stateUtility.Dangerous))
		return
	end
end

require(replicatedStorage.Effect.Payload)

replicatedStorage.Remotes.FX.OnClientEvent:Connect(function(arg, arg2)
	local sender = arg2.Sender

	if genv.AutoBountyRun == now then
		if not sender then
			return
		end

		if sender == localPlayer then
			return
		end

		if not sender.Character then
			return
		end

		if not table.find(genv.ConfigAutoBounty.Settings.DodgeSkills, arg2.Name) then
			return
		end

		local humanoidRootPart2 = sender.Character:FindFirstChild("HumanoidRootPart")
		local n = humanoidRootPart2 and humanoidRootPart.Position - humanoidRootPart2.Position

		if not n then
			return
		end

		if n.Magnitude > 150 then
			return
		end
		stateUtility.DodgeUntil = tick() + 0.6
		stateUtility.DodgeFrom = humanoidRootPart2
		return
	end
end)

stateUtility.ShouldRetreat = function()
	local safeMode = genv.ConfigAutoBounty.Settings.SafeMode
	local n = humanoid.Health / humanoid.MaxHealth * 100
	local target = tbl.TargetUtility.Target
	local playerFromCharacter, safe

	if n < safeMode[2] then
		if stateUtility.Safe then
			if target then
				playerFromCharacter = players:GetPlayerFromCharacter(target)

				if n < 50 then
					if playerFromCharacter then
						if stateUtility.Blacklist[playerFromCharacter] then
							if n < safeMode[2] then
								stateUtility.Safe = true

								if n > safeMode[3] then
									stateUtility.Safe = false
									safe = safeMode[1] and stateUtility.Safe
								else
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								end
							elseif n > safeMode[3] then
								stateUtility.Safe = false
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							else
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							end
						elseif target:FindFirstChild("HumanoidRootPart") then
							if (target.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude < 150 then
								if target.Humanoid.Health / target.Humanoid.MaxHealth * 100 > n then
									stateUtility.MarkDangerous(playerFromCharacter)

									if n < safeMode[2] then
										stateUtility.Safe = true

										if n > safeMode[3] then
											stateUtility.Safe = false
											safe = safeMode[1]
											if safe then
												safe = stateUtility.Safe
												return safe
											end
										else
											safe = safeMode[1]
											if safe then
												safe = stateUtility.Safe
												return safe
											end
										end
									elseif n > safeMode[3] then
										stateUtility.Safe = false
										safe = safeMode[1]
										if safe then
											safe = stateUtility.Safe
											return safe
										end
									else
										safe = safeMode[1]
										if safe then
											safe = stateUtility.Safe
											return safe
										end
									end
								elseif n < safeMode[2] then
									stateUtility.Safe = true

									if n > safeMode[3] then
										stateUtility.Safe = false
										safe = safeMode[1]
										if safe then
											safe = stateUtility.Safe
											return safe
										end
									else
										safe = safeMode[1]
										if safe then
											safe = stateUtility.Safe
											return safe
										end
									end
								elseif n > safeMode[3] then
									stateUtility.Safe = false
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								else
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								end
							elseif n < safeMode[2] then
								stateUtility.Safe = true

								if n > safeMode[3] then
									stateUtility.Safe = false
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								else
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								end
							elseif n > safeMode[3] then
								stateUtility.Safe = false
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							else
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							end
						elseif n < safeMode[2] then
							stateUtility.Safe = true

							if n > safeMode[3] then
								stateUtility.Safe = false
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							else
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							end
						elseif n > safeMode[3] then
							stateUtility.Safe = false
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						else
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						end
					elseif n < safeMode[2] then
						stateUtility.Safe = true

						if n > safeMode[3] then
							stateUtility.Safe = false
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						else
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						end
					elseif n > safeMode[3] then
						stateUtility.Safe = false
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					else
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					end
				elseif n < safeMode[2] then
					stateUtility.Safe = true

					if n > safeMode[3] then
						stateUtility.Safe = false
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					else
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					end
				elseif n > safeMode[3] then
					stateUtility.Safe = false
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				else
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				end
			elseif n < safeMode[2] then
				stateUtility.Safe = true

				if n > safeMode[3] then
					stateUtility.Safe = false
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				else
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				end
			elseif n > safeMode[3] then
				stateUtility.Safe = false
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			else
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			end
		elseif target then
			stateUtility.MarkDangerous(players:GetPlayerFromCharacter(target))
			playerFromCharacter = players:GetPlayerFromCharacter(target)

			if n < 50 then
				if playerFromCharacter then
					if stateUtility.Blacklist[playerFromCharacter] then
						if n < safeMode[2] then
							stateUtility.Safe = true

							if n > safeMode[3] then
								stateUtility.Safe = false
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							else
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							end
						elseif n > safeMode[3] then
							stateUtility.Safe = false
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						else
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						end
					elseif target:FindFirstChild("HumanoidRootPart") then
						if (target.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude < 150 then
							if target.Humanoid.Health / target.Humanoid.MaxHealth * 100 > n then
								stateUtility.MarkDangerous(playerFromCharacter)

								if n < safeMode[2] then
									stateUtility.Safe = true

									if n > safeMode[3] then
										stateUtility.Safe = false
										safe = safeMode[1]
										if safe then
											safe = stateUtility.Safe
											return safe
										end
									else
										safe = safeMode[1]
										if safe then
											safe = stateUtility.Safe
											return safe
										end
									end
								elseif n > safeMode[3] then
									stateUtility.Safe = false
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								else
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								end
							elseif n < safeMode[2] then
								stateUtility.Safe = true

								if n > safeMode[3] then
									stateUtility.Safe = false
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								else
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								end
							elseif n > safeMode[3] then
								stateUtility.Safe = false
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							else
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							end
						elseif n < safeMode[2] then
							stateUtility.Safe = true

							if n > safeMode[3] then
								stateUtility.Safe = false
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							else
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							end
						elseif n > safeMode[3] then
							stateUtility.Safe = false
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						else
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						end
					elseif n < safeMode[2] then
						stateUtility.Safe = true

						if n > safeMode[3] then
							stateUtility.Safe = false
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						else
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						end
					elseif n > safeMode[3] then
						stateUtility.Safe = false
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					else
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					end
				elseif n < safeMode[2] then
					stateUtility.Safe = true

					if n > safeMode[3] then
						stateUtility.Safe = false
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					else
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					end
				elseif n > safeMode[3] then
					stateUtility.Safe = false
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				else
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				end
			elseif n < safeMode[2] then
				stateUtility.Safe = true

				if n > safeMode[3] then
					stateUtility.Safe = false
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				else
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				end
			elseif n > safeMode[3] then
				stateUtility.Safe = false
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			else
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			end
		elseif n < safeMode[2] then
			stateUtility.Safe = true

			if n > safeMode[3] then
				stateUtility.Safe = false
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			else
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			end
		elseif n > safeMode[3] then
			stateUtility.Safe = false
			safe = safeMode[1]
			if safe then
				safe = stateUtility.Safe
				return safe
			end
		else
			safe = safeMode[1]
			if safe then
				safe = stateUtility.Safe
				return safe
			end
		end
	elseif target then
		playerFromCharacter = players:GetPlayerFromCharacter(target)

		if n < 50 then
			if playerFromCharacter then
				if stateUtility.Blacklist[playerFromCharacter] then
					if n < safeMode[2] then
						stateUtility.Safe = true

						if n > safeMode[3] then
							stateUtility.Safe = false
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						else
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						end
					elseif n > safeMode[3] then
						stateUtility.Safe = false
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					else
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					end
				elseif target:FindFirstChild("HumanoidRootPart") then
					if (target.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude < 150 then
						if target.Humanoid.Health / target.Humanoid.MaxHealth * 100 > n then
							stateUtility.MarkDangerous(playerFromCharacter)

							if n < safeMode[2] then
								stateUtility.Safe = true

								if n > safeMode[3] then
									stateUtility.Safe = false
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								else
									safe = safeMode[1]
									if safe then
										safe = stateUtility.Safe
										return safe
									end
								end
							elseif n > safeMode[3] then
								stateUtility.Safe = false
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							else
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							end
						elseif n < safeMode[2] then
							stateUtility.Safe = true

							if n > safeMode[3] then
								stateUtility.Safe = false
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							else
								safe = safeMode[1]
								if safe then
									safe = stateUtility.Safe
									return safe
								end
							end
						elseif n > safeMode[3] then
							stateUtility.Safe = false
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						else
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						end
					elseif n < safeMode[2] then
						stateUtility.Safe = true

						if n > safeMode[3] then
							stateUtility.Safe = false
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						else
							safe = safeMode[1]
							if safe then
								safe = stateUtility.Safe
								return safe
							end
						end
					elseif n > safeMode[3] then
						stateUtility.Safe = false
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					else
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					end
				elseif n < safeMode[2] then
					stateUtility.Safe = true

					if n > safeMode[3] then
						stateUtility.Safe = false
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					else
						safe = safeMode[1]
						if safe then
							safe = stateUtility.Safe
							return safe
						end
					end
				elseif n > safeMode[3] then
					stateUtility.Safe = false
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				else
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				end
			elseif n < safeMode[2] then
				stateUtility.Safe = true

				if n > safeMode[3] then
					stateUtility.Safe = false
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				else
					safe = safeMode[1]
					if safe then
						safe = stateUtility.Safe
						return safe
					end
				end
			elseif n > safeMode[3] then
				stateUtility.Safe = false
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			else
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			end
		elseif n < safeMode[2] then
			stateUtility.Safe = true

			if n > safeMode[3] then
				stateUtility.Safe = false
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			else
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			end
		elseif n > safeMode[3] then
			stateUtility.Safe = false
			safe = safeMode[1]
			if safe then
				safe = stateUtility.Safe
				return safe
			end
		else
			safe = safeMode[1]
			if safe then
				safe = stateUtility.Safe
				return safe
			end
		end
	elseif n < 50 then
		if n < safeMode[2] then
			stateUtility.Safe = true

			if n > safeMode[3] then
				stateUtility.Safe = false
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			else
				safe = safeMode[1]
				if safe then
					safe = stateUtility.Safe
					return safe
				end
			end
		elseif n > safeMode[3] then
			stateUtility.Safe = false
			safe = safeMode[1]
			if safe then
				safe = stateUtility.Safe
				return safe
			end
		else
			safe = safeMode[1]
			if safe then
				safe = stateUtility.Safe
				return safe
			end
		end
	elseif n < safeMode[2] then
		stateUtility.Safe = true

		if n > safeMode[3] then
			stateUtility.Safe = false
			safe = safeMode[1]
			if safe then
				safe = stateUtility.Safe
				return safe
			end
		else
			safe = safeMode[1]
			if safe then
				safe = stateUtility.Safe
				return safe
			end
		end
	elseif n > safeMode[3] then
		stateUtility.Safe = false
		safe = safeMode[1]
		if safe then
			safe = stateUtility.Safe
			return safe
		end
	else
		safe = safeMode[1]
		if safe then
			safe = stateUtility.Safe
			return safe
		end
	end

	return safe
end

stateUtility.RetreatGoal = function()
	local position = humanoidRootPart.Position
	local v5, v6, v7 = pairs(tbl.TargetUtility.GetEnemies())
	local n = 600
	local v8 = nil

	for _, v11 in v5, v6, v7 do
		local humanoidRootPart2 = v11.Character:FindFirstChild("HumanoidRootPart")

		if humanoidRootPart2 then
			local v12 = n

			local v16 = v8
			local v17 = v12
			local v18 = humanoidRootPart2

			if (v18.Position - position).Magnitude < v17 then
				n = (v18.Position - position).Magnitude
				v8 = v18
			else
				local v23 = v16
				n = v17
				v8 = v23
			end
		end
	end

	local v11 = v8

	if not v11 then
		return Vector3.new(position.X, 2000, position.Z)
	end

	local n4 = (position - v11.Position) * Vector3.new(1, 0, 1)
	local cframe = CFrame.Angles(0, math.sin(tick() * 2) * 0.7, 0)
	local v12 = cframe
	local vectorToWorldSpace = cframe.VectorToWorldSpace
	local v13 = v12
	local v14, v15, unit, v16

	if n4.Magnitude > 0.1 then
		local v17 = n4
		v14 = vectorToWorldSpace
		v15 = v13
		unit = v17.Unit or Vector3.new(1, 0, 0)
	else
		v14 = vectorToWorldSpace
		v15 = v13
		unit = Vector3.new(1, 0, 0)
		v16 = v14(v15, unit)
		return Vector3.new(position.X, 2000, position.Z) + v16 * 400
	end

	v16 = v14(v15, unit)
	return Vector3.new(position.X, 2000, position.Z) + v16 * 400
end

local skillsUtility = tbl.SkillsUtility

skillsUtility.IsReady = function(arg, arg2)
	local flag = localPlayer.PlayerGui.Main.Skills:FindFirstChild(arg.Name)
	flag = flag and flag:FindFirstChild(arg2)

	if flag then
		local cooldown = flag:FindFirstChild("Cooldown")

		if cooldown then
			flag = flag.Cooldown.Size.X.Scale == 0 and flag.Title.TextColor3 == Color3.new(1, 1, 1)
		else
			flag = cooldown
		end
	end

	return flag
end

skillsUtility.GetTool = function(arg)
	local v5 = nil

	for _, child in pairs(localPlayer.Backpack:GetChildren()) do
		if child:IsA("Tool") and child.ToolTip == arg then
			v5 = child
		end
	end

	for _, child in pairs(character:GetChildren()) do
		if child:IsA("Tool") and child.ToolTip == arg then
			v5 = child
		end
	end

	return v5
end

skillsUtility.SkipUntil = {}

skillsUtility.UseReady = function(arg)
	local flag = arg.Humanoid.Health <= arg.Humanoid.MaxHealth * 0.4
	local v5, v6, v7 = pairs({ "Blox Fruit", "Sword", "Gun", "Melee" })
	local flag2 = false

	for _, v10 in v5, v6, v7 do
		local v11 = genv.ConfigAutoBounty.Weapons[v10]
		local v12 = skillsUtility.GetTool(v10)

		if v11 and v11[1] and v12 then
			local now2 = tick()
			local v13 = skillsUtility.SkipUntil[v12.Name]
			local v14, v15, v16, v17, flag3

			if v13 then
				local v21 = now2
				local v22 = v13

				flag3 = v21 > v22
			else
				local v20 = now2

				flag3 = v20 > 0
			end

			if flag3 then
				local flag4, v22, v23, v24, v25

				if flag then
					flag4 = v10 == "Melee"
				else
					flag4 = flag
				end

				if not flag4 then
					if v12.Parent ~= character then
						humanoid:EquipTool(v12)
						localPlayer.PlayerGui.Main.Skills:WaitForChild(v12.Name, 0.5)
						task.wait(0.05)
					end

					local v30, v31, v32 = pairs({ "Z", "X", "C", "V", "F" })

					local flag5 = false

					for k, v42 in v30, v31, v32 do
						local v43 = v11[k + 1]

						if v43 then
							local v50 = v43

							if v50[1] and tbl.TargetUtility.Target and skillsUtility.IsReady(v12, v42) then
								local v59 = v50

								skillsUtility.CastingAt = tick()
								local n5 = 15
								local n6 = 1
								local n7 = 0 + n6

								while not ((arg.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude < 8) do
									task.wait(0.03)
									if n7 + n6 <= n5 then
										n7 += n6
										continue
									end
									break
								end

								virtualInputManager:SendKeyEvent(true, Enum.KeyCode[v42], false, game)
								task.wait(v59[2])
								virtualInputManager:SendKeyEvent(false, Enum.KeyCode[v42], false, game)
								task.wait(v59[3])
								flag5 = true
							end
						end
					end

					if not flag5 then
						skillsUtility.SkipUntil[v12.Name] = tick() + 1
					end

					if not flag2 then
						flag2 = flag5
					end
				end
			end
		end
	end

	skillsUtility.Empty = not flag2
	local Melee = skillsUtility.GetTool("Melee")
	if flag2 then
		return
	end

	if Melee then
		if flag then
			return
		end

		if (arg.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude > 15 then
			return
		end

		if Melee.Parent ~= character then
			humanoid:EquipTool(Melee)
		end

		local n3 = workspace.CurrentCamera.ViewportSize / 2
		virtualInputManager:SendMouseButtonEvent(n3.X, n3.Y, 0, true, game, 0)
		task.wait(0.05)
		virtualInputManager:SendMouseButtonEvent(n3.X, n3.Y, 0, false, game, 0)
		return
	end
end

task.spawn(function()
	while task.wait(0.05) do
		if genv.AutoBountyRun == now then
			local target = tbl.TargetUtility.Target

			if
				target
				and target:FindFirstChild("HumanoidRootPart")
				and not stateUtility.Safe
				and (target.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude < 50
			then
				pcall(skillsUtility.UseReady, target)
			end

			continue
		end

		break
	end
end)

task.spawn(function()
	while task.wait(math.random(3, 8) / 10) do
		if genv.AutoBountyRun == now then
			local target = tbl.TargetUtility.Target

			if
				target
				and target:FindFirstChild("HumanoidRootPart")
				and not stateUtility.Safe
				and tick() - (skillsUtility.CastingAt or 0) > 0.8
				and (target.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude < 50
			then
				local v5 = ({ "Q", "Space", "Space" })[math.random(3)]
				tweenUtility.FreeUntil = tick() + 0.35
				virtualInputManager:SendKeyEvent(true, Enum.KeyCode[v5], false, game)
				task.wait(0.05)
				virtualInputManager:SendKeyEvent(false, Enum.KeyCode[v5], false, game)
			end

			continue
		end

		break
	end
end)

v2.Callbacks.Hop = hopUtility.Hop

v2.Callbacks.Skip = function()
	local target = tbl.TargetUtility.Target
	target = target and players:GetPlayerFromCharacter(target)

	if target then
		stateUtility.Blacklist[target] = true
	end
end

local setTotal = v2.SetTotal
local v5 = tonumber
local txt = isfile("AutoBountyTotal.txt")
local v6, v7, txt2

if txt then
	v6 = setTotal
	v7 = v5
	txt2 = readfile("AutoBountyTotal.txt")
else
	v6 = setTotal
	v7 = v5
	txt2 = txt
end

v6(v7(txt2) or 0)
local suspiciousKills

if genv.AutoBountySuspicious then
	if genv.AutoBountySuspicious[1] == game.JobId then
		suspiciousKills = genv.AutoBountySuspicious[2] or 0
	else
		suspiciousKills = 0
	end
else
	suspiciousKills = 0
end

hopUtility.SuspiciousKills = suspiciousKills

hopUtility.SuspiciousWatcher = replicatedStorage.Remotes.CommE.OnClientEvent:Connect(function(arg, arg2)
	if genv.AutoBountyRun ~= now then
		return hopUtility.SuspiciousWatcher:Disconnect()
	end

	if arg ~= "Notify" then
		return
	end

	if not tostring(arg2):find("uspicious") then
		return
	end

	hopUtility.SuspiciousKills = hopUtility.SuspiciousKills + 1
	genv.AutoBountySuspicious = { game.JobId, hopUtility.SuspiciousKills }
	return
end)

stateUtility.Format = function(arg)
	return (tostring(math.floor(arg)):reverse():gsub("%d%d%d", "%1,"):reverse():gsub("^,", ""))
end

stateUtility.Webhook = function(arg, arg2, arg3, arg4)
	local webhooks = genv.ConfigAutoBounty.Webhooks

	if webhooks and webhooks[1] then
		if webhooks[2] == "" then
			return
		end

		task.spawn(function()
			local imageUrl = arg4
				and obj.HttpService:JSONDecode(request({
					Url = "https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds="
						.. arg4
						.. "&size=150x150&format=Png",
					Method = "GET",
				}).Body).data[1].imageUrl

			local v8 = request
			local tbl4 = { Url = webhooks[2], Method = "POST", Headers = { ["Content-Type"] = "application/json" } }
			local httpService = obj.HttpService
			local v9 = httpService
			local jsonEncode = httpService.JSONEncode
			local v10 = v9
			local tbl5 = { username = "Night Hub", avatar_url = "https://nighthub.site/logo.png" }
			local tbl6 = {}

			local tbl7 = {
				author = { name = "Auto Bounty", icon_url = "https://nighthub.site/logo.png" },
				title = arg,
				description = arg2,
				color = 16747208,
				fields = arg3,
			}

			local v11 = imageUrl
			local v12, v13, v14, v15, v16, v17, v18, thumbnail

			if v11 then
				v12 = v8
				v13 = tbl4
				v14 = jsonEncode
				v15 = v10
				v16 = tbl5
				v17 = tbl6
				v18 = tbl7
				thumbnail = { url = v11 }
			else
				v12 = v8
				v13 = tbl4
				v14 = jsonEncode
				v15 = v10
				v16 = tbl5
				v17 = tbl6
				v18 = tbl7
				thumbnail = v11
			end

			v18.thumbnail = thumbnail
			v18.image = { url = "https://nighthub.site/bounty.gif?v=2" }
			v18.footer = { text = "discord.gg/VnHnDCTVCE" }
			v18.timestamp = DateTime.now():ToIsoDate()
			v17[1] = v18
			v16.embeds = v17
			v13.Body = v14(v15, v16)
			v12(v13)
		end)

		return
	end
end

task.spawn(function()
	local value = localPlayer.leaderstats["Bounty/Honor"].Value
	local v8 = nil
	local str = "Unknown"

	while task.wait(0.5) do
		if genv.AutoBountyRun == now then
			local value2 = localPlayer.leaderstats["Bounty/Honor"].Value

			if value2 > value then
				v2.AddEarned(value2 - value)
				v2.AddKill()
				v2.AddTotal(value2 - value)
				writefile("AutoBountyTotal.txt", tostring(v2.Total))
				local webhook = stateUtility.Webhook
				local str2 = "+" .. stateUtility.Format(value2 - value)
				local tbl4 = {}
				local tbl5 = { name = "Bounty", value = stateUtility.Format(value2), inline = true }
				local tbl6 = { name = "Total", value = stateUtility.Format(v2.Total), inline = true }
				local tbl7 = { name = "Account", value = "||" .. localPlayer.Name .. "||", inline = true }
				tbl4[1] = tbl5
				tbl4[2] = tbl6
				tbl4[3] = tbl7
				webhook(str2, str, tbl4, v8)
				value = value2
			else
				value = value2
			end

			local target = tbl.TargetUtility.Target
			local playerFromCharacter = target and players:GetPlayerFromCharacter(target)

			if playerFromCharacter and target:FindFirstChild("Humanoid") and target.Humanoid.Health <= 0 then
				stateUtility.Blacklist[playerFromCharacter] = true
			end

			if
				playerFromCharacter
				and target:FindFirstChild("HumanoidRootPart")
				and target:FindFirstChild("Humanoid")
			then
				local str2 = playerFromCharacter.DisplayName .. " (@" .. playerFromCharacter.Name .. ")"
				local userId = playerFromCharacter.UserId

				v2.SetTarget({
					Name = playerFromCharacter.DisplayName,
					UserId = playerFromCharacter.UserId,
					Level = playerFromCharacter.Data.Level.Value,
					Sea = tonumber(string.match(tostring(workspace:GetAttribute("MAP")), "%d")),
					Bounty = playerFromCharacter.leaderstats["Bounty/Honor"].Value,
					Health = target.Humanoid.Health / target.Humanoid.MaxHealth * 100,
					Distance = (target.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude,
				})

				v8 = userId
				str = str2
			elseif v2.UserId then
				v2.SetTarget()
			end

			continue
		end

		break
	end
end)

task.spawn(function()
	local health = humanoid.Health

	while task.wait(1) do
		if genv.AutoBountyRun == now then
			local target = tbl.TargetUtility.Target

			if target then
				local v8 = health
				local v9 = target

				if v8 - humanoid.Health > humanoid.MaxHealth * 0.3 then
					stateUtility.MarkDangerous(players:GetPlayerFromCharacter(v9))
				end
			end

			health = humanoid.Health
			continue
		end

		break
	end
end)

tbl.Step = function()
	local state = 1
	local v8, unit, v9, magnitude, magnitude2, n, v10, seatPart, v11, children, v12, __fit1294, __fis1294, __fic1294, v13, v14, extentsSize, v15, v16, v17, v18, vector, now2, v19, castingAt, n2, n3, dodgeFrom, unit2, lastHealth, lastHealth2, hurtAt, hoverUntil, v20, v21, v22, position, n4, v23, v24

	while true do
		if state <= 23 then
			if state == 1 then
				local bountyLock = genv.ConfigAutoBounty.BountyLock
				if not bountyLock then
					state = 2
					continue
				end

				if not bountyLock[1] then
					state = 2
					continue
				end

				if not (localPlayer.leaderstats["Bounty/Honor"].Value >= bountyLock[2]) then
					state = 2
					continue
				end

				if stateUtility.Locked then
					v2.SetStatus("Bounty Locked")
					tweenUtility.FlyTo(Vector3.new(humanoidRootPart.Position.X, 9999999, humanoidRootPart.Position.Z))
					return task.wait(1)
				end

				stateUtility.Locked = true
				tbl.TargetUtility.Target = nil
				local webhook = stateUtility.Webhook
				local v25 = stateUtility.Format(bountyLock[2])
				local tbl4 = {}

				local tbl5 = {
					name = "Bounty",
					value = stateUtility.Format(localPlayer.leaderstats["Bounty/Honor"].Value),
					inline = true,
				}

				local tbl6 = { name = "Total", value = stateUtility.Format(v2.Total), inline = true }
				local tbl7 = { name = "Account", value = "||" .. localPlayer.Name .. "||", inline = true }
				tbl4[1] = tbl5
				tbl4[2] = tbl6
				tbl4[3] = tbl7
				webhook("Bounty Lock", v25, tbl4, localPlayer.UserId)
				v2.SetStatus("Bounty Locked")
				tweenUtility.FlyTo(Vector3.new(humanoidRootPart.Position.X, 9999999, humanoidRootPart.Position.Z))
				return task.wait(1)
			elseif state == 2 then
				if stateUtility.ShouldRetreat() then
					v2.SetStatus("Low HP")
					tweenUtility.FlyTo(stateUtility.RetreatGoal())
					return
				end

				if not genv.ConfigAutoBounty.Settings.SkipRaceV4 then
					state = 3
					continue
				end
				local v25 = tbl.TargetUtility.NearbyV4()
				if not v25 then
					state = 3
					continue
				end
				v2.SetStatus("Avoid V4")
				local n5 = (humanoidRootPart.Position - v25.Position) * Vector3.new(1, 0, 1)
				local position2 = v25.Position

				if n5.Magnitude > 0.1 then
					v8 = position2
					unit = n5.Unit
					if unit then
						state = 46
						continue
					end
				else
					v8 = position2
				end

				unit = Vector3.new(1, 0, 0)
				state = 46
			elseif state == 3 then
				local target = tbl.TargetUtility.Target

				if target then
					local playerFromCharacter = players:GetPlayerFromCharacter(target)
					if hopUtility.SuspiciousKills >= 2 then
						state = 44
						continue
					end

					if not playerFromCharacter then
						state = 4
						continue
					end

					if not tbl.TargetUtility.CanTarget(playerFromCharacter) then
						state = 4
						continue
					end
					v9 = target
					magnitude = (v9.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude
					magnitude2 = ((v9.HumanoidRootPart.Position - humanoidRootPart.Position) * Vector3.new(1, 0, 1)).Magnitude
					n = tbl.AimUtility.Velocity * Vector3.new(1, 0, 1)

					if n.Magnitude > 100 then
						state = 5
					else
						state = 6
					end
				else
					if hopUtility.SuspiciousKills >= 2 then
						state = 44
						continue
					end
					state = 4
				end
			elseif state == 4 then
				v9 = tbl.TargetUtility.PickNearest()
				if not v9 then
					state = 45
					continue
				end
				magnitude = (v9.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude
				magnitude2 = ((v9.HumanoidRootPart.Position - humanoidRootPart.Position) * Vector3.new(1, 0, 1)).Magnitude
				n = tbl.AimUtility.Velocity * Vector3.new(1, 0, 1)
				if n.Magnitude > 100 then
					state = 5
					continue
				end
				v10 = nil
				if humanoid.Health < humanoid.MaxHealth * 0.5 then
					state = 8
					continue
				end

				if humanoid.Health >= humanoid.MaxHealth * 0.7 then
					state = 10
					continue
				end

				if magnitude > 150 and stateUtility.Healing then
					v2.SetStatus("Healing")
					return tweenUtility.FlyTo(stateUtility.RetreatGoal())
				end

				if magnitude2 > 1500 then
					state = 12
				else
					state = 13
				end
			elseif state == 5 then
				local n5 = math.min(n.Magnitude + 100, 400)
				if not n5 then
					state = 6
					continue
				end
				v10 = n5
				state = 7
			elseif state == 6 then
				v10 = nil
				state = 7
			elseif state == 7 then
				if humanoid.Health < humanoid.MaxHealth * 0.5 then
					state = 8
				else
					state = 9
				end
			elseif state == 8 then
				stateUtility.Healing = true
				state = 9
			elseif state == 9 then
				if humanoid.Health >= humanoid.MaxHealth * 0.7 then
					state = 10
				else
					state = 11
				end
			elseif state == 10 then
				stateUtility.Healing = false
				state = 11
			elseif state == 11 then
				if magnitude > 150 and stateUtility.Healing then
					v2.SetStatus("Healing")
					return tweenUtility.FlyTo(stateUtility.RetreatGoal())
				end

				if magnitude2 > 1500 then
					state = 12
					continue
				end

				if magnitude2 > 800 then
					state = 14
				else
					state = 15
				end
			elseif state == 12 then
				local v25 = gravityUtility.Ready()
				if not v25 then
					state = 13
					continue
				end
				v2.SetStatus("Teleport")

				if humanoidRootPart.Position.Y < 250 then
					return tweenUtility.FlyTo(
						Vector3.new(humanoidRootPart.Position.X, 300, humanoidRootPart.Position.Z)
					)
				else
					local n5 = v9.HumanoidRootPart.Position
						+ ((humanoidRootPart.Position - v9.HumanoidRootPart.Position) * Vector3.new(1, 0, 1)).Unit
							* 150
					local z = n5.Z
					return gravityUtility.Teleport(v25, Vector3.new(n5.X, math.max(n5.Y + 60, 100), z))
				end
			elseif state == 13 then
				if magnitude2 > 800 then
					state = 14
				else
					state = 15
				end
			elseif state == 14 then
				if gravityUtility.Owned() then
					state = 15
					continue
				end
				stateUtility.Sailing = true
				state = 15
			elseif state == 15 then
				if not (magnitude2 < 300) then
					state = 16
					continue
				end
				stateUtility.Sailing = false
				state = 16
			elseif state == 16 then
				seatPart = v9.Humanoid.SeatPart
				v11 = pairs
				if not seatPart then
					state = 17
					continue
				end
				children = workspace.Boats:GetChildren()

				if children then
					state = 18
				else
					state = 17
				end
			elseif state == 17 then
				children = {}
				state = 18
			elseif state == 18 then
				local v25, v26, v27 = v11(children)
				v12 = nil
				__fit1294, __fis1294, __fic1294 = v25, v26, v27
				if type(__fit1294) ~= "table" then
					state = 19
					continue
				end
				__fit1294, __fis1294, __fic1294 = pairs(__fit1294)
				state = 19
			elseif state == 19 then
				local v25, v26 = __fit1294(__fis1294, __fic1294)
				__fic1294 = v25

				if v25 == nil then
					local v27 = seatPart
					local v28 = v12
					local v29 = v27

					if stateUtility.Sailing then
						v2.SetStatus("Sailing")
						boatUtility.Travel(v9.HumanoidRootPart.Position)
						return
					else
						local v30 = v28
						local v31 = v29
						local v32 = v30

						if v32 then
							local v33 = v31
							local v34 = v32
							local v35 = v33

							if magnitude2 < 1500 then
								local v36 = v34
								v13 = v35
								v14 = v36
								extentsSize = v14:GetExtentsSize()
								if not (n.Magnitude > 20) then
									state = 36
									continue
								end
								local v37 = v13
								v15 = v14
								local v38 = v37
								local unit3 = n.Unit

								if unit3 then
									v16 = extentsSize
									v17 = unit3
									state = 37
									continue
								else
									local v39 = v15
									v13 = v38
									v14 = v39
									state = 36
									continue
								end
							end
						end

						if magnitude > 150 then
							v2.SetStatus("Chasing")
							local n5 = tbl.AimUtility.Predict(v9)
								+ n * math.min(magnitude / 300, 2)
								+ Vector3.new(0, 20, 0)

							if magnitude2 > 300 then
								v18 = n5
								if not (humanoidRootPart.Position.Y < 140) then
									state = 34
									continue
								end
								local vector2 =
									Vector3.new(humanoidRootPart.Position.X, 160, humanoidRootPart.Position.Z)
								if not vector2 then
									state = 34
									continue
								end
								vector = vector2
								state = 35
							else
								vector = n5
								state = 35
							end
						else
							now2 = tick()
							local n5 = now2 * 4 + math.sin(now2 * 1.3) * 6
							local n6 = 10 + math.sin(now2 * 2.7) * 4
							local vector2 =
								Vector3.new(math.cos(n5) * n6, 9 + math.sin(now2 * 3.3) * 6, math.sin(n5) * n6)

							if skillsUtility.Empty then
								v19 = vector2
								state = 21
							else
								v19 = vector2
								castingAt = skillsUtility.CastingAt
								if castingAt then
									state = 20
									continue
								end
								castingAt = 0
								state = 20
							end
						end
					end
				else
					local v27 = seatPart
					local v28 = v12
					local v29 = v27

					if v29:IsDescendantOf(v26) then
						seatPart = v29
						v12 = v26
						state = 19
					else
						local v30 = v28
						seatPart = v29
						v12 = v30
						state = 19
					end
				end
			elseif state == 20 then
				if now2 - castingAt < 0.6 then
					state = 21
					continue
				end
				n2 = 1
				state = 22
			elseif state == 21 then
				n2 = 0.3
				state = 22
			elseif state == 22 then
				n3 = v19 * n2
				local dodgeUntil = stateUtility.DodgeUntil

				if dodgeUntil then
					local flag = now2 < dodgeUntil

					if flag then
						dodgeFrom = stateUtility.DodgeFrom
						if not dodgeFrom then
							state = 23
							continue
						end

						if not dodgeFrom.Parent then
							state = 23
							continue
						end
						local n5 = (humanoidRootPart.Position - dodgeFrom.Position) * Vector3.new(1, 0, 1)

						if n5.Magnitude > 0.1 then
							unit2 = n5.Unit
						else
							n3 = Vector3.new(1, 0, 0) * 40 + Vector3.new(0, 30, 0)
							state = 23
							continue
						end
					else
						dodgeFrom = flag
						state = 23
						continue
					end
				else
					local flag = now2 < 0

					if flag then
						dodgeFrom = stateUtility.DodgeFrom
						if not dodgeFrom then
							state = 27
							continue
						end

						if not dodgeFrom.Parent then
							state = 27
							continue
						end
						local n5 = (humanoidRootPart.Position - dodgeFrom.Position) * Vector3.new(1, 0, 1)
						if not (n5.Magnitude > 0.1) then
							state = 25
							continue
						end
						unit2 = n5.Unit
					else
						dodgeFrom = flag
						state = 27
						continue
					end
				end

				if unit2 then
					state = 26
				else
					state = 25
				end
			elseif state == 23 then
				lastHealth = stateUtility.LastHealth
				if lastHealth then
					state = 24
					continue
				end
				lastHealth = 0
				state = 24
			end
		elseif state == 24 then
			if lastHealth - humanoid.Health > humanoid.MaxHealth * 0.02 then
				state = 29
			else
				state = 30
			end
		elseif state == 25 then
			unit2 = Vector3.new(1, 0, 0)
			state = 26
		elseif state == 26 then
			n3 = unit2 * 40 + Vector3.new(0, 30, 0)
			state = 27
		elseif state == 27 then
			lastHealth2 = stateUtility.LastHealth
			if lastHealth2 then
				state = 28
				continue
			end
			lastHealth2 = 0
			state = 28
		elseif state == 28 then
			if lastHealth2 - humanoid.Health > humanoid.MaxHealth * 0.02 then
				state = 29
			else
				state = 30
			end
		elseif state == 29 then
			stateUtility.HurtAt = now2
			state = 30
		elseif state == 30 then
			stateUtility.LastHealth = humanoid.Health
			if not skillsUtility.Empty then
				state = 32
				continue
			end
			hurtAt = stateUtility.HurtAt
			if hurtAt then
				state = 31
				continue
			end
			hurtAt = 0
			state = 31
		elseif state == 31 then
			if not (now2 - hurtAt < 1) then
				state = 32
				continue
			end
			stateUtility.HoverUntil = now2 + 2
			state = 32
		elseif state == 32 then
			hoverUntil = stateUtility.HoverUntil
			if hoverUntil then
				state = 33
				continue
			end
			hoverUntil = 0
			state = 33
		elseif state == 33 then
			local setStatus, str

			if now2 < hoverUntil then
				n3 = Vector3.new(n3.X, 70, n3.Z)
				setStatus = v2.SetStatus
				str = "Hovering"
			else
				setStatus = v2.SetStatus

				if dodgeFrom then
					str = "Dodging"
				else
					str = "Hunting"
				end
			end

			setStatus(str)
			local n5 = v9.HumanoidRootPart.Position + n * 0.15 + n3
			local z = n5.Z
			tweenUtility.FlyTo(Vector3.new(n5.X, math.max(n5.Y, 12), z), v9.HumanoidRootPart, v10)
			return
		elseif state == 34 then
			local z = v18.Z
			vector = Vector3.new(v18.X, math.max(v18.Y, 150), z)
			state = 35
		elseif state == 35 then
			tweenUtility.FlyTo(vector, v9.HumanoidRootPart, v10)
			return
		elseif state == 36 then
			local unit3 = (v13.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit
			v15 = v14
			v16 = extentsSize
			v17 = unit3
			state = 37
		elseif state == 37 then
			local raycastParams = RaycastParams.new()
			raycastParams.FilterDescendantsInstances = { character, v9 }
			local hit = workspace:Raycast(humanoidRootPart.Position, Vector3.new(0, -30, 0), raycastParams)

			if hit then
				local v25 = v15
				v20 = v16
				local v26 = hit
				if not v26.Instance:IsDescendantOf(v25) then
					state = 38
					continue
				end
				tweenUtility.Stop()

				if humanoidRootPart.Position.Y - v26.Position.Y < 8 then
					return v2.SetStatus("On Boat")
				else
					humanoidRootPart.AssemblyLinearVelocity = n
						+ Vector3.new(0, humanoidRootPart.AssemblyLinearVelocity.Y, 0)
					return v2.SetStatus("Landing")
				end
			else
				v20 = v16
				state = 38
			end
		elseif state == 38 then
			v21 = (humanoidRootPart.Position - v9.HumanoidRootPart.Position):Dot(v17)
			local n5 = math.max(v20.X, v20.Z) / 2

			if v21 <= 0 then
				v22 = n5
				if not (magnitude > 300) then
					state = 39
					continue
				end
				local v25 = gravityUtility.Ready()

				if v25 then
					v2.SetStatus("Teleport")
					local n6 = v9.HumanoidRootPart.Position + v17 * (v22 + 60 + n.Magnitude * 1.5)
					return gravityUtility.Teleport(v25, Vector3.new(n6.X, v9.HumanoidRootPart.Position.Y + 20, n6.Z))
				else
					state = 39
				end
			else
				v22 = n5
				position = v9.HumanoidRootPart.Position
				if v21 > 0 then
					state = 40
					continue
				end
				n4 = v22 + 40 + n.Magnitude * magnitude / 300
				state = 42
			end
		elseif state == 39 then
			position = v9.HumanoidRootPart.Position

			if v21 > 0 then
				state = 40
			else
				state = 41
			end
		elseif state == 40 then
			local v25 = v21
			if not v25 then
				state = 41
				continue
			end
			v23 = position
			v24 = v25
			state = 43
		elseif state == 41 then
			n4 = v22 + 40 + n.Magnitude * magnitude / 300
			state = 42
		elseif state == 42 then
			v23 = position
			v24 = n4
			state = 43
		elseif state == 43 then
			local n5 = v23 + v17 * v24
			local setStatus = v2.SetStatus
			local v25, v26, str

			if v21 > 0 then
				v25 = n5
				v26 = setStatus
				str = "Waiting Boat"
			else
				v25 = n5
				v26 = setStatus
				str = "Boarding"
			end

			v26(str)
			local flyTo = tweenUtility.FlyTo
			local vector2 = Vector3.new
			local x = v25.X
			local y = v9.HumanoidRootPart.Position.Y
			local n6

			if v21 > 0 then
				n6 = 8
			else
				n6 = 40
			end

			flyTo(vector2(x, y + n6, v25.Z), v9.HumanoidRootPart, math.clamp(n.Magnitude + 100, 300, 450))
			return
		elseif state == 44 then
			tbl.TargetUtility.Target = nil
			state = 45
		elseif state == 45 then
			v2.SetStatus("Hopping")
			tweenUtility.FlyTo(Vector3.new(humanoidRootPart.Position.X, 9999999, humanoidRootPart.Position.Z))
			hopUtility.Hop()
			return task.wait(1)
		elseif state == 46 then
			local n5 = v8 + unit * 400
			local z = n5.Z
			tweenUtility.FlyTo(Vector3.new(n5.X, math.max(humanoidRootPart.Position.Y, 300), z))
			return
		end
	end
end

while task.wait() do
	if genv.AutoBountyRun == now then
		local ok, result = pcall(tbl.Step)

		if not ok then
			warn("AutoBounty", result)
		end

		continue
	end

	break
end
