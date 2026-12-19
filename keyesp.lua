local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local gui = Instance.new("ScreenGui")
gui.Name = "KeyESP_GUI"
gui.ResetOnSpawn = false
gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 180)
frame.Position = UDim2.new(0, 30, 0.3, 0)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.Text = "Infectious Smile | Key ESP"
title.TextColor3 = Color3.new(1, 1, 1)
title.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
title.Parent = frame

local function createButton(text, y, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.9, 0, 0, 30)
    button.Position = UDim2.new(0.05, 0, 0, y)
    button.Text = text
    button.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Parent = frame
    button.MouseButton1Click:Connect(callback)
    return button
end

local espEnabled = false

local function updateESP()
    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj.Name:lower():find("key") then
            if obj:IsA("BasePart") or obj:IsA("Model") then
                local h = obj:FindFirstChild("KeyHighlight")

                if espEnabled and not h then
                    h = Instance.new("Highlight")
                    h.Name = "KeyHighlight"
                    h.FillColor = Color3.fromRGB(0, 255, 0)
                    h.OutlineColor = Color3.new(1, 1, 1)
                    h.Parent = obj
                elseif not espEnabled and h then
                    h:Destroy()
                end
            end
        end
    end
end

createButton("Key ESP: ON / OFF", 45, function()
    espEnabled = not espEnabled
    updateESP()
end)

createButton("Close GUI", 85, function()
    gui:Destroy()
end)local function createESP(obj)
    if obj:IsA("Tool") or obj:IsA("Model") or obj:IsA("BasePart") then
        local h = Instance.new("Highlight")
        h.FillColor = Color3.fromRGB(0, 255, 0)
        h.OutlineColor = Color3.new(1, 1, 1)
        h.Parent = obj
    end
end

for _, obj in pairs(workspace:GetDescendants()) do
    if obj.Name:lower():find("key") then
        createESP(obj)
    end
end

workspace.DescendantAdded:Connect(function(obj)
    if obj.Name:lower():find("key") then
        task.wait(0.2)
        createESP(obj)
    end
end)
