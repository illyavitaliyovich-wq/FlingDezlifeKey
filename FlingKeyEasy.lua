local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local lp = Players.LocalPlayer

local KEY = "Fling" -- твой ключ


local gui = Instance.new("ScreenGui")
gui.Parent = lp.PlayerGui
gui.ResetOnSpawn = false


local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,260,0,180)
frame.Position = UDim2.new(0.5,-130,0.4,0)
frame.BackgroundColor3 = Color3.fromRGB(25,25,30)
frame.Active = true


local corner = Instance.new("UICorner", frame)
corner.CornerRadius = UDim.new(0,15)


-- движение телефона
local dragging = false
local startPos
local startInput

frame.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		startInput = i.Position
		startPos = frame.Position
	end
end)

UIS.InputChanged:Connect(function(i)
	if dragging and i.UserInputType == Enum.UserInputType.Touch then
		local d = i.Position-startInput
		frame.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset+d.X,
			startPos.Y.Scale,
			startPos.Y.Offset+d.Y
		)
	end
end)

UIS.InputEnded:Connect(function()
	dragging=false
end)



local title = Instance.new("TextLabel",frame)
title.Size=UDim2.new(1,0,0,40)
title.BackgroundTransparency=1
title.Text="Code System"
title.TextScaled=true
title.TextColor3=Color3.new(1,1,1)



local box = Instance.new("TextBox",frame)
box.Position=UDim2.new(0,15,0,55)
box.Size=UDim2.new(1,-30,0,35)
box.PlaceholderText="Pls Key"
box.Text="Code"


local load = Instance.new("TextButton",frame)
load.Position=UDim2.new(0,15,0,105)
load.Size=UDim2.new(1,-30,0,40)
load.Text="Load Code"



load.MouseButton1Click:Connect(function()

	if box.Text == KEY then
		
		gui:Destroy()

-- ✅ Улучшенная версия Touch Fling с красивым современным GUI

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local lp = Players.LocalPlayer
local playerGui = lp:WaitForChild("PlayerGui")

-- Главный ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TouchFlingPremium"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

-- Главная рамка
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 240, 0, 160)
MainFrame.Position = UDim2.new(0.4, 0, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

-- Закругления
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainFrame

-- Обводка
local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(80, 200, 255)
UIStroke.Thickness = 1.5
UIStroke.Transparency = 0.4
UIStroke.Parent = MainFrame

-- Градиент сверху
local TopGradient = Instance.new("UIGradient")
TopGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 50)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 25))
}
TopGradient.Rotation = 90
TopGradient.Parent = MainFrame

-- Заголовок
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "Fling made by dezlife"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 22
Title.Font = Enum.Font.GothamBold
Title.Parent = MainFrame

local TitleStroke = Instance.new("UIStroke")
TitleStroke.Color = Color3.fromRGB(80, 200, 255)
TitleStroke.Thickness = 0.8
TitleStroke.Parent = Title

-- Кнопка закрытия
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -35, 0, 5)
CloseButton.BackgroundTransparency = 1
CloseButton.Text = "-"
CloseButton.TextColor3 = Color3.fromRGB(255, 80, 80)
CloseButton.TextSize = 20
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Parent = MainFrame

-- Тоггл
local ToggleFrame = Instance.new("Frame")
ToggleFrame.Size = UDim2.new(0, 180, 0, 55)
ToggleFrame.Position = UDim2.new(0.5, -90, 0.45, 0)
ToggleFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
ToggleFrame.Parent = MainFrame

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 25)
ToggleCorner.Parent = ToggleFrame

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Color3.fromRGB(60, 60, 70)
ToggleStroke.Thickness = 1
ToggleStroke.Parent = ToggleFrame

local ToggleLabel = Instance.new("TextLabel")
ToggleLabel.Size = UDim2.new(0.6, 0, 1, 0)
ToggleLabel.BackgroundTransparency = 1
ToggleLabel.Text = "Fling Vip"
ToggleLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
ToggleLabel.TextSize = 18
ToggleLabel.Font = Enum.Font.GothamSemibold
ToggleLabel.TextXAlignment = Enum.TextXAlignment.Left
ToggleLabel.Position = UDim2.new(0.1, 0, 0, 0)
ToggleLabel.Parent = ToggleFrame

local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0, 50, 0, 50)
ToggleButton.Position = UDim2.new(1, -58, 0.5, -25)
ToggleButton.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
ToggleButton.Text = ""
ToggleButton.Parent = ToggleFrame

local ToggleBtnCorner = Instance.new("UICorner")
ToggleBtnCorner.CornerRadius = UDim.new(1, 0)
ToggleBtnCorner.Parent = ToggleButton

local ToggleCircle = Instance.new("Frame")
ToggleCircle.Size = UDim2.new(0, 38, 0, 38)
ToggleCircle.Position = UDim2.new(0.5, -19, 0.5, -19)
ToggleCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ToggleCircle.Parent = ToggleButton

local CircleCorner = Instance.new("UICorner")
CircleCorner.CornerRadius = UDim.new(1, 0)
CircleCorner.Parent = ToggleCircle

-- Переменные
local hiddenfling = false
local flingThread = nil

local function animateToggle(on)
    local goal = {}
    if on then
        goal.BackgroundColor3 = Color3.fromRGB(80, 255, 120)
        ToggleLabel.TextColor3 = Color3.fromRGB(80, 255, 120)
        TweenService:Create(ToggleCircle, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {Position = UDim2.new(1, -44, 0.5, -19)}):Play()
    else
        goal.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
        ToggleLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
        TweenService:Create(ToggleCircle, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {Position = UDim2.new(0.5, -19, 0.5, -19)}):Play()
    end
    TweenService:Create(ToggleButton, TweenInfo.new(0.3), goal):Play()
end

local function startFling()
    local c, hrp, vel, movel = nil, nil, nil, 0.1
    
    while hiddenfling and lp.Character do
        RunService.Heartbeat:Wait()
        
        c = lp.Character
        hrp = c and c:FindFirstChild("HumanoidRootPart")
        
        if hrp then
            vel = hrp.Velocity
            hrp.Velocity = vel * 10000 + Vector3.new(0, 10000, 0)
            RunService.RenderStepped:Wait()
            hrp.Velocity = vel
            RunService.Stepped:Wait()
            hrp.Velocity = vel + Vector3.new(0, movel, 0)
            movel = -movel
        end
    end
end

-- Логика тоггла
ToggleButton.MouseButton1Click:Connect(function()
    hiddenfling = not hiddenfling
    animateToggle(hiddenfling)
    
    if hiddenfling then
        flingThread = coroutine.create(startFling)
        coroutine.resume(flingThread)
    else
        hiddenfling = false
    end
end)

-- Закрытие
CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Анимация появления
MainFrame.BackgroundTransparency = 1
MainFrame.Size = UDim2.new(0, 200, 0, 130)
TweenService:Create(MainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back), {
    BackgroundTransparency = 0,
    Size = UDim2.new(0, 240, 0, 160)
}):Play()

-- Авторестарт при респавне
lp.CharacterAdded:Connect(function()
    task.wait(1)
    if hiddenfling then
        flingThread = coroutine.create(startFling)
        coroutine.resume(flingThread)
    end
end)

print("✅ Premium Touch Fling загружен! Наслаждайся красивым меню.")

		print("Скрипт запущен")

	else
		box.Text=""
		box.PlaceholderText="X"
	end

end)
