local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

-- Берём сам блок, где сидит TouchInterest
local cage = workspace.Map.LobbiesFarm:GetChildren()[2].Cage
local touchPart = cage:GetChildren()[3] -- та самая часть с TouchInterest

-- Телепортируем игрока прямо на поверхность блока
local pos = touchPart.Position + Vector3.new(0, 3, 0) -- чуть выше, чтобы упасть и "дотронуться"
hrp.CFrame = CFrame.new(pos)


-- Ждём кнопку Accept
local accept = player:WaitForChild("PlayerGui")
    :WaitForChild("GameGui")
    :WaitForChild("Screen")
    :WaitForChild("Middle")
    :WaitForChild("MapPicker")
    :WaitForChild("Inventory")
    :WaitForChild("Frame")
    :WaitForChild("Actions")
    :WaitForChild("Items")
    :WaitForChild("Accept")

-- Если кнопка уже есть
if accept:FindFirstChild("GamepadButton") then
    print("GamepadButton уже есть!")
else
    accept.ChildAdded:Connect(function(child)
        if child.Name == "GamepadButton" then
            print("GamepadButton появился!")
            local args = {"map_farm"}
            game:GetService("ReplicatedStorage"):WaitForChild("RemoteFunctions")
                :WaitForChild("LobbySetMap_6"):InvokeServer(unpack(args))
        end
    end)
end
