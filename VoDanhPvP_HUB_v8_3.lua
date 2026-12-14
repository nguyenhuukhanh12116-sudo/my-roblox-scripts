
-- Script Update Notification
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "VoDanhUpdate"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 110)
frame.Position = UDim2.new(0.5, -150, 0.35, 0)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -45, 0, 40)
title.Position = UDim2.new(0, 12, 0, 5)
title.BackgroundTransparency = 1
title.Text = "Script Update"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 19
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = frame

-- Close button
local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 30, 0, 30)
close.Position = UDim2.new(1, -35, 0, 7)
close.BackgroundColor3 = Color3.fromRGB(180, 45, 45)
close.Text = "×"
close.TextColor3 = Color3.new(1, 1, 1)
close.TextSize = 22
close.Font = Enum.Font.GothamBold
close.Parent = frame

Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)

-- Copy button
local copy = Instance.new("TextButton")
copy.Size = UDim2.new(1, -24, 0, 42)
copy.Position = UDim2.new(0, 12, 0, 55)
copy.BackgroundColor3 = Color3.fromRGB(65, 105, 225)
copy.Text = "COPY"
copy.TextColor3 = Color3.new(1, 1, 1)
copy.TextSize = 15
copy.Font = Enum.Font.GothamBold
copy.Parent = frame

Instance.new("UICorner", copy).CornerRadius = UDim.new(0, 8)

local code = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/nguyenhuukhanh12116-sudo/my-roblox-scripts/refs/heads/main/VoDanhPvP_HUB.lua"))()'

copy.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(code)
        copy.Text = "COPIED!"
        task.wait(1.5)
        copy.Text = "COPY"
    else
        copy.Text = "NOT SUPPORTED"
    end
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

gui.Parent = CoreGui
