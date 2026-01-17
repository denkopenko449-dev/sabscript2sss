`-- zzzz lag pooper no skid
game:GetService("Players").LocalPlayer.PlayerGui.TruckSpawningUI:Destroy()
while true do 
task.wait(0.0001)
local Event = game:GetService("ReplicatedStorage").TruckSpawningEvents.PlaceVehicle
Event:FireServer(
    "PoliceTruck"
)
end

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local function onCharacterAdded(character)
    local humanoid = character:WaitForChild("Humanoid")
    humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
    humanoid.StateChanged:Connect(function(_, newState)
        if newState == Enum.HumanoidStateType.Seated then
            humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
    end)
end
if player.Character then
    onCharacterAdded(player.Character)
end
player.CharacterAdded:Connect(onCharacterAdded)`

and then execute this after to keep your position:

`local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local character
local rootPart
local lastSafeCFrame
local MAX_DISTANCE = 0.1
local function onCharacterAdded(char)
    character = char
    rootPart = char:WaitForChild("HumanoidRootPart")
    lastSafeCFrame = rootPart.CFrame
    RunService.Heartbeat:Connect(function()
        if not rootPart or not rootPart.Parent then return end
        local distance = (rootPart.Position - lastSafeCFrame.Position).Magnitude
        if distance > MAX_DISTANCE then
            rootPart.CFrame = lastSafeCFrame
        else
            lastSafeCFrame = rootPart.CFrame
        end
    end)
end
if player.Character then
    onCharacterAdded(player.Character)
end
player.CharacterAdded:Connect(onCharacterAdded)`
