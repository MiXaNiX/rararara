local lobbies = workspace.Map.LobbiesFarm:GetChildren()
local targetLobby

for _, lobby in ipairs(lobbies) do
    if lobby:GetAttribute("DefaultMaxPlayers") == 1 then
        targetLobby = lobby
        break
    end
end

if targetLobby then
    print("Найден нужный лобби:", targetLobby.Name)
    
    -- Для примера телепортация к первому блоку Cage
    local cage = targetLobby:FindFirstChild("Cage")
    if cage then
        local firstPart = cage:GetChildren()[1] -- можно выбрать нужный индекс
        if firstPart then
            local player = game.Players.LocalPlayer
            local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart") 
                        or player.CharacterAdded:Wait():WaitForChild("HumanoidRootPart")
            
            -- телепортируем игрока к блоку
            hrp.CFrame = firstPart.CFrame + Vector3.new(0, 5, 0) -- чуть выше блока
            print("Игрок телепортирован к блоку")
        end
    end
else
    warn("Нужный лобби не найден!")
end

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
