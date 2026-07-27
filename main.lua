-- ====================================================================
-- COMBINED EXECUTOR TOOL: TOXIC TACTICS & GOOGLE AI UTILITY
-- ====================================================================

local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")

-- 1. EXECUTE THE CUSTOM GITHUB SCRIPT FROM THE IMAGE
task.spawn(function()
    local success, err = pcall(function()
        loadstring(game:HttpGet("https://githubusercontent.com", true))()
    end)
    if not success then
        warn("Main Script failed to load from GitHub: " .. tostring(err))
    end
end)

-- 2. CREATE THE CUSTOM CREDITED CONSOLE TOGGLE BUTTON
if CoreGui:FindFirstChild("ConsoleToggleUI") then
    CoreGui.ConsoleToggleUI:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ConsoleToggleUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

local Button = Instance.new("TextButton")
Button.Size = UDim2.new(0, 160, 0, 50)
Button.Position = UDim2.new(0.05, 0, 0.2, 0)
Button.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Button.TextColor3 = Color3.fromRGB(0, 255, 140)
Button.TextSize = 11
Button.Font = Enum.Font.Code
Button.Text = "Made By Google AI &\nToxic Tactics\n[ OPEN CONSOLE ]"
Button.BorderSizePixel = 0
Button.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = Button

-- Draggable logic for mobile screens
local dragging, dragInput, dragStart, startPos

Button.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Button.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

Button.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        Button.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Tap listener to show/hide Roblox's native logging window
local isOpen = false
Button.MouseButton1Click:Connect(function()
    isOpen = not isOpen
    pcall(function()
        StarterGui:SetCore("DevConsoleVisible", isOpen)
    end)
    
    if isOpen then
        Button.TextColor3 = Color3.fromRGB(255, 50, 50)
        Button.Text = "Made By Google AI &\nToxic Tactics\n[ CLOSE LOGS ]"
    else
        Button.TextColor3 = Color3.fromRGB(0, 255, 140)
        Button.Text = "Made By Google AI &\nToxic Tactics\n[ OPEN CONSOLE ]"
    end
end)
