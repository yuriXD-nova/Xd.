--------------------------------------------------
-- NOVAXD HUB FINAL – DRAG FUNCIONAL NO DELTA
--------------------------------------------------

-- CONFIG
getgenv().XD_HUB_ENABLED = false
local TARGET_SOUND = "rbxassetid://128387076668435"
local TIKTOK_LINK = "https://www.tiktok.com/@yuri.idk2?_r=1&_t=ZS-92wdXklgsq1"
local TIKTOK_ICON = "rbxassetid://113809957021998"

-- SERVICES
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

local Remote = ReplicatedStorage
	:WaitForChild("Packages")
	:WaitForChild("Net")
	:WaitForChild("RE/352aad58-c786-4998-886b-3e4fa390721e")

-- REMOVE GUI ANTIGO
pcall(function()
	if CoreGui:FindFirstChild("NOVAXDHub") then
		CoreGui.NOVAXDHub:Destroy()
	end
end)

--------------------------------------------------
-- GUI BASE
--------------------------------------------------
local gui = Instance.new("ScreenGui")
gui.Name = "NOVAXDHub"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0, 200, 0, 90)
frame.Position = UDim2.new(0, 20, 0.4, 0)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.BorderSizePixel = 0
frame.Active = true
Instance.new("UICorner", frame).CornerRadius = UDim.new(0,14)

--------------------------------------------------
-- TÍTULO NOVAXD
--------------------------------------------------
local title = Instance.new("TextLabel")
title.Parent = frame
title.Size = UDim2.new(1, -60, 0, 25)
title.Position = UDim2.new(0, 10, 0, 5)
title.BackgroundTransparency = 1
title.Text = "NOVAXD"
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.TextColor3 = Color3.new(1,1,1)
title.TextXAlignment = Enum.TextXAlignment.Left

-- STATUS DOT AO LADO DO TÍTULO
local statusDot = Instance.new("Frame")
statusDot.Parent = frame
statusDot.Size = UDim2.new(0, 15, 0, 15)
statusDot.Position = UDim2.new(0, 100, 0, 7)
statusDot.BackgroundColor3 = Color3.fromRGB(170,0,0)
Instance.new("UICorner", statusDot).CornerRadius = UDim.new(1,0)

local function updateStatusDot()
	if getgenv().XD_HUB_ENABLED then
		statusDot.BackgroundColor3 = Color3.fromRGB(0,170,0)
	else
		statusDot.BackgroundColor3 = Color3.fromRGB(170,0,0)
	end
end
updateStatusDot()

--------------------------------------------------
-- MINIMIZAR
--------------------------------------------------
local minimize = Instance.new("TextButton")
minimize.Parent = frame
minimize.Size = UDim2.new(0, 25, 0, 25)
minimize.Position = UDim2.new(1, -30, 0, 5)
minimize.Text = "-"
minimize.Font = Enum.Font.GothamBold
minimize.TextSize = 18
minimize.TextColor3 = Color3.new(1,1,1)
minimize.BackgroundColor3 = Color3.fromRGB(40,40,40)
minimize.BorderSizePixel = 0
Instance.new("UICorner", minimize)

--------------------------------------------------
-- TOGGLE BOLINHA (MAIOR)
--------------------------------------------------
local toggleDot = Instance.new("Frame")
toggleDot.Parent = frame
toggleDot.Size = UDim2.new(0, 30, 0, 30)
toggleDot.Position = UDim2.new(0, 10, 0, 45)
toggleDot.BackgroundColor3 = Color3.fromRGB(170,0,0)
Instance.new("UICorner", toggleDot).CornerRadius = UDim.new(1,0)

toggleDot.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		getgenv().XD_HUB_ENABLED = not getgenv().XD_HUB_ENABLED
		updateStatusDot()
		if getgenv().XD_HUB_ENABLED then
			toggleDot.BackgroundColor3 = Color3.fromRGB(0,170,0)
		else
			toggleDot.BackgroundColor3 = Color3.fromRGB(170,0,0)
		end
	end
end)

--------------------------------------------------
-- TIKTOK ICON
--------------------------------------------------
local tiktok = Instance.new("ImageButton")
tiktok.Parent = frame
tiktok.Size = UDim2.new(0, 32, 0, 32)
tiktok.Position = UDim2.new(0, 80, 0, 44)
tiktok.Image = TIKTOK_ICON
tiktok.BackgroundColor3 = Color3.fromRGB(0,0,0)
tiktok.BorderSizePixel = 0
tiktok.AutoButtonColor = true
Instance.new("UICorner", tiktok).CornerRadius = UDim.new(1,0)

local tiktokStroke = Instance.new("UIStroke")
tiktokStroke.Parent = tiktok
tiktokStroke.Thickness = 2
tiktokStroke.Color = Color3.fromRGB(0, 255, 255)
tiktokStroke.Transparency = 0.2

tiktok.MouseButton1Click:Connect(function()
	if setclipboard then
		setclipboard(TIKTOK_LINK)
	end
end)

--------------------------------------------------
-- MINIMIZAR LOGICA
--------------------------------------------------
local minimized = false
minimize.MouseButton1Click:Connect(function()
	minimized = not minimized
	if minimized then
		frame.Size = UDim2.new(0, 200, 0, 35)
		minimize.Text = "+"
		toggleDot.Visible = false
		tiktok.Visible = false
	else
		frame.Size = UDim2.new(0, 200, 0, 90)
		minimize.Text = "-"
		toggleDot.Visible = true
		tiktok.Visible = true
	end
end)

--------------------------------------------------
-- DRAG FUNCIONAL (SEM BUG)
--------------------------------------------------
local dragging = false
local dragStart, startPos

frame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = frame.Position
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
	or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		frame.Position = UDim2.new(
			startPos.X.Scale, startPos.X.Offset + delta.X,
			startPos.Y.Scale, startPos.Y.Offset + delta.Y
		)
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)

--------------------------------------------------
-- SOUND DETECTOR
--------------------------------------------------
local function getRandomPlayer()
	local list = {}
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			table.insert(list, plr)
		end
	end
	if #list == 0 then return end
	return list[math.random(#list)]
end

local function executeOnPlayer(player)
	local args = {
		"78a772b6-9e1c-4827-ab8b-04a07838f298",
		player,
		"balloon"
	}
	Remote:FireServer(unpack(args))
end

local function onSoundAdded(obj)
	if obj:IsA("Sound") and obj.SoundId == TARGET_SOUND then
		obj.Played:Connect(function()
			if not getgenv().XD_HUB_ENABLED then return end
			local target = getRandomPlayer()
			if target then
				executeOnPlayer(target)
			end
		end)
	end
end

for _, v in ipairs(workspace:GetDescendants()) do
	onSoundAdded(v)
end
workspace.DescendantAdded:Connect(onSoundAdded)
