--------------------------------------------------
-- XD HUB TOGGLE + SOUND DETECTOR (FINAL FIX)
--------------------------------------------------

getgenv().XD_HUB_ENABLED = false

local UIS = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer

--------------------------------------------------
-- GUI
--------------------------------------------------

local gui = Instance.new("ScreenGui")
gui.Name = "XDHub"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.fromOffset(140, 50)
frame.Position = UDim2.fromScale(0.05, 0.4)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.BorderSizePixel = 0
frame.Active = true

Instance.new("UICorner", frame).CornerRadius = UDim.new(1,0)

local text = Instance.new("TextLabel")
text.Parent = frame
text.Size = UDim2.fromScale(0.6, 1)
text.Position = UDim2.fromScale(0.05, 0)
text.BackgroundTransparency = 1
text.Text = "XD hub"
text.TextColor3 = Color3.new(1,1,1)
text.Font = Enum.Font.GothamBold
text.TextScaled = true

local toggle = Instance.new("Frame")
toggle.Parent = frame
toggle.Size = UDim2.fromOffset(36,36)
toggle.Position = UDim2.fromScale(0.72,0.14)
toggle.BorderSizePixel = 0

Instance.new("UICorner", toggle).CornerRadius = UDim.new(1,0)

local function updateToggle()
	if getgenv().XD_HUB_ENABLED then
		toggle.BackgroundColor3 = Color3.fromRGB(0,200,0)
	else
		toggle.BackgroundColor3 = Color3.fromRGB(200,0,0)
	end
end
updateToggle()

--------------------------------------------------
-- DRAG + CLICK (SEM BUG)
--------------------------------------------------

local dragging = false
local dragStart
local startPos
local moved = false

frame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch
	or input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		moved = false
		dragStart = input.Position
		startPos = frame.Position
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and (
		input.UserInputType == Enum.UserInputType.Touch
		or input.UserInputType == Enum.UserInputType.MouseMovement
	) then
		local delta = input.Position - dragStart

		if math.abs(delta.X) > 5 or math.abs(delta.Y) > 5 then
			moved = true
		end

		if moved then
			frame.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch
	or input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false

		-- Só alterna se NÃO foi drag
		if not moved then
			getgenv().XD_HUB_ENABLED = not getgenv().XD_HUB_ENABLED
			updateToggle()
		end
	end
end)

--------------------------------------------------
-- SEU SCRIPT (CONTROLADO PELO TOGGLE)
--------------------------------------------------

local TARGET_SOUND = "rbxassetid://128387076668435"

local Remote = ReplicatedStorage
	:WaitForChild("Packages")
	:WaitForChild("Net")
	:WaitForChild("RE/352aad58-c786-4998-886b-3e4fa390721e")

-- Player aleatório (não você)
local function getRandomPlayer()
	local list = {}
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			table.insert(list, plr)
		end
	end
	if #list == 0 then return nil end
	return list[math.random(1, #list)]
end

-- Executa o remote
local function executeOnPlayer(player)
	if not player then return end

	local args = {
		"78a772b6-9e1c-4827-ab8b-04a07838f298",
		player,
		"balloon"
	}

	Remote:FireServer(unpack(args))
end

-- Detectar som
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

-- Sons já existentes
for _, v in ipairs(workspace:GetDescendants()) do
	onSoundAdded(v)
end

-- Novos sons
workspace.DescendantAdded:Connect(onSoundAdded)
