--========================================
--          THIEN BAO PRO VIP
--========================================

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "ThienBaoProVIP"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(390, 290)
main.Position = UDim2.new(0.5, -195, 0.5, -145)
main.BackgroundColor3 = Color3.fromRGB(20, 18, 30)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(155, 75, 255)
stroke.Thickness = 2

-- TITLE
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 45)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.Text = "THIÊN BẢO PRO VIP"
title.TextColor3 = Color3.fromRGB(190, 125, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.Parent = main

-- CLOSE
local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 32)
close.Position = UDim2.new(1, -42, 0, 7)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.BackgroundColor3 = Color3.fromRGB(100, 40, 130)
close.Parent = main

Instance.new("UICorner", close).CornerRadius = UDim.new(0, 6)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- BUTTON CONTENT
local messages = {
    {"Auto Farm", "minh huy ngu dốt"},
    {"Auto Quest", "vinh ngu"},
    {"Player ESP", "tuất dốt"}
}

for i, data in ipairs(messages) do
    local y = 55 + (i - 1) * 68

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -30, 0, 42)
    button.Position = UDim2.fromOffset(15, y)
    button.BackgroundColor3 = Color3.fromRGB(42, 37, 55)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Text = data[1] .. " : OFF"
    button.Parent = main

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)

    local message = Instance.new("TextLabel")
    message.Size = UDim2.new(1, -30, 0, 22)
    message.Position = UDim2.fromOffset(15, y + 42)
    message.BackgroundTransparency = 1
    message.Text = data[2]
    message.TextColor3 = Color3.fromRGB(255, 110, 160)
    message.TextSize = 13
    message.Font = Enum.Font.GothamBold
    message.Visible = false
    message.Parent = main

    local enabled = false

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        button.Text = data[1] .. (enabled and " : ON" or " : OFF")
        button.BackgroundColor3 = enabled
            and Color3.fromRGB(110, 50, 175)
            or Color3.fromRGB(42, 37, 55)
        message.Visible = enabled
    end)
end

print("THIEN BAO PRO VIP LOADED")
