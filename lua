local player = game.Players.LocalPlayer
local button = script.Parent

-- Set your base position here
local basePosition = Vector3.new(0,0,0) -- Replace with your base coordinates
local flyDistance = 205 -- studs to fly
local flyDuration = 1.5 -- seconds noclip lasts

-- Utility: noclip on/off
local function setNoclip(state)
    local char = player.Character
    if not char then return end
    for _, part in pairs(char:GetChildren()) do
        if part:IsA("BasePart") then
            part.CanCollide = not state
        end
    end
end

-- Create platform behind player
local function createPlatform()
    local char = player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    
    local platform = Instance.new("Part")
    platform.Name = "StealPlatform"
    platform.Shape = Enum.PartType.Block
    platform.Size = Vector3.new(6, 1, 6)
    platform.Material = Enum.Material.Neon
    platform.BrickColor = BrickColor.new("Cyan")
    platform.CanCollide = true
    platform.CFrame = hrp.CFrame * CFrame.new(0, -3.5, -5) -- Behind and below player
    platform.Parent = workspace
    
    -- Remove platform after steal completes
    game:GetService("Debris"):AddItem(platform, 3)
    
    return platform
end

-- Fly toward base function
local function flyToBase()
    local char = player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local startPos = hrp.Position
    local targetPos = startPos + (basePosition - startPos).Unit * flyDistance

    local startTime = tick()
    while tick() - startTime < flyDuration do
        local alpha = (tick() - startTime)/flyDuration
        hrp.CFrame = CFrame.new(startPos:Lerp(targetPos, alpha))
        wait(0.03)
    end
end

-- Button text setup
button.Text = "INSTA STEAL"
button.TextSize = 18

-- Button click
button.MouseButton1Click:Connect(function()
    local char = player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    
    -- Optional: visual glitch effect
    local cam = workspace.CurrentCamera
    cam.FieldOfView = 80
    cam.CameraType = Enum.CameraType.Scriptable

    -- Create platform
    createPlatform()
    
    -- Activate noclip and fly
    setNoclip(true)
    flyToBase()
    setNoclip(false)

    cam.CameraType = Enum.CameraType.Custom
end)
