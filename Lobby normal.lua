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
local player = game.Players.LocalPlayer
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

local function waitForGamepadButton()
    local button = accept:FindFirstChild("GamepadButton")
    if button then
        return button
    end

    local event = Instance.new("BindableEvent")
    local connection
    connection = accept.ChildAdded:Connect(function(child)
        if child.Name == "GamepadButton" then
            event:Fire(child)
            connection:Disconnect()
        end
    end)

    return event.Event:Wait()
end

-- Ждём кнопку
local gamepadButton = waitForGamepadButton()

-- Делаем выбор карты
task.wait(0.8)

local args = { [1] = "map_jungle" }
game:GetService("ReplicatedStorage"):WaitForChild("RemoteFunctions"):WaitForChild("LobbySetMap_6"):InvokeServer(unpack(args))
