-- Ждём игрока и его персонажа
local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

-- Телепортируемся на стартовую позицию в лобби
hrp.CFrame = CFrame.new(85.05, 63.51, 778.09)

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
