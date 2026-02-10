--[[
    HamzHub v1.3 FIXED
    Small UI Image + Main UI Yellow/Green
    Instant Fishing REAL + Safe Teleport
    By Hamz
]]

--// Services
local Players = game:GetService("Players")
local LP = Players.LocalPlayer

--// State
local MAIN_OPEN = false
local INSTANT_FISH = false

--// GUI
local gui = Instance.new("ScreenGui")
gui.Name = "HamzHub"
gui.ResetOnSpawn = false
gui.Parent = LP:WaitForChild("PlayerGui")

--========================--
-- 🔘 SMALL UI (IMAGE)
--========================--
local small = Instance.new("ImageButton")
small.Parent = gui
small.Size = UDim2.new(0,50,0,50)
small.Position = UDim2.new(0,20,0.5,-25)
small.Image = "rbxassetid://7072728344" -- icon (aman, bisa ganti)
small.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
small.BorderSizePixel = 0
small.AutoButtonColor = true
small.Active = true
small.Draggable = true

--========================--
-- 🖥️ MAIN UI
--========================--
local main = Instance.new("Frame")
main.Parent = gui
main.Size = UDim2.new(0,380,0,270)
main.Position = UDim2.new(0.5,-190,0.5,-135)
main.BackgroundColor3 = Color3.fromRGB(200, 255, 120)
main.BorderSizePixel = 0
main.Visible = false
main.Active = true
main.Draggable = true

local title = Instance.new("TextLabel")
title.Parent = main
title.Size = UDim2.new(1,0,0,40)
title.Text = "HamzHub | Fish It"
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.TextColor3 = Color3.fromRGB(30,60,20)
title.BackgroundColor3 = Color3.fromRGB(255, 240, 150)
title.BorderSizePixel = 0

local holder = Instance.new("Frame")
holder.Parent = main
holder.Position = UDim2.new(0,10,0,50)
holder.Size = UDim2.new(1,-20,1,-60)
holder.BackgroundTransparency = 1

local list = Instance.new("UIListLayout", holder)
list.Padding = UDim.new(0,8)

--========================--
-- 🔘 BUTTON MAKER (FIX)
--========================--
local function makeButton(text, callback)
    local b = Instance.new("TextButton")
    b.Parent = holder
    b.Size = UDim2.new(1,0,0,36)
    b.Text = text
    b.Font = Enum.Font.Gotham
    b.TextSize = 14
    b.TextColor3 = Color3.fromRGB(40,70,20)
    b.BackgroundColor3 = Color3.fromRGB(240,255,200)
    b.BorderSizePixel = 0

    b.MouseButton1Click:Connect(function()
        pcall(function()
            callback(b)
        end)
    end)

    return b
end

--========================--
-- 🎣 INSTANT FISHING (REAL)
--========================--
makeButton("Instant Fishing : OFF", function(btn)
    INSTANT_FISH = not INSTANT_FISH
    btn.Text = "Instant Fishing : "..(INSTANT_FISH and "ON" or "OFF")

    if INSTANT_FISH then
        task.spawn(function()
            while INSTANT_FISH do
                pcall(function()
                    local char = LP.Character
                    if not char then return end

                    local tool = char:FindFirstChildOfClass("Tool")
                    if tool then
                        tool:Activate() -- INI YANG BENER
                    end
                end)
                task.wait(0.2)
            end
        end)
    end
end)

--========================--
-- 🗺️ SAFE TELEPORT (ANTI ERROR)
--========================--
local function getTeleportCFrame(obj)
    if obj:IsA("BasePart") then
        return obj.CFrame
    end
    for _,v in ipairs(obj:GetDescendants()) do
        if v:IsA("BasePart") then
            return v.CFrame
        end
    end
end

local Islands = {
    "FishermanIsland",
    "Kohana",
    "KohanaVolcano",
    "CoralReefs",
    "TropicalGrove",
    "CraterIsland",
    "LostIsle",
    "AncientJungle",
    "EsotericDepths"
}

for _,name in ipairs(Islands) do
    makeButton("Teleport → "..name, function()
        local target = workspace:FindFirstChild(name, true)
        if not target then return end

        local cf = getTeleportCFrame(target)
        if not cf then return end

        local char = LP.Character or LP.CharacterAdded:Wait()
        local hrp = char:WaitForChild("HumanoidRootPart")
        hrp.CFrame = cf + Vector3.new(0,5,0)
    end)
end

--========================--
-- 🔁 UI TOGGLE
--========================--
small.MouseButton1Click:Connect(function()
    MAIN_OPEN = not MAIN_OPEN
    main.Visible = MAIN_OPEN
end)

print("✅ HamzHub v1.3 FIXED Loaded")
