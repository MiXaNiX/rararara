local function runScript()

        local success, err = pcall(function()
            -- Основной скрипт: ставим помидоры, апгрейд и т.д.
            

                wait(0.5)local ba=Instance.new("ScreenGui")
                local ca=Instance.new("TextLabel")local da=Instance.new("Frame")
                local _b=Instance.new("TextLabel")local ab=Instance.new("TextLabel")ba.Parent=game.CoreGui
                ba.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;ca.Parent=ba;ca.Active=true
                ca.BackgroundColor3=Color3.new(0.176471,0.176471,0.176471)ca.Draggable=true
                ca.Position=UDim2.new(0.698610067,0,0.098096624,0)ca.Size=UDim2.new(0,370,0,52)
                ca.Font=Enum.Font.SourceSansSemibold;ca.Text="Anti AFK Script"ca.TextColor3=Color3.new(0,1,1)
                ca.TextSize=22;da.Parent=ca
                da.BackgroundColor3=Color3.new(0.196078,0.196078,0.196078)da.Position=UDim2.new(0,0,1.0192306,0)
                da.Size=UDim2.new(0,370,0,107)_b.Parent=da
                _b.BackgroundColor3=Color3.new(0.176471,0.176471,0.176471)_b.Position=UDim2.new(0,0,0.800455689,0)
                _b.Size=UDim2.new(0,370,0,21)_b.Font=Enum.Font.Arial;_b.Text="Made by Dynamic. (please subscribe)"
                _b.TextColor3=Color3.new(0,1,1)_b.TextSize=20;ab.Parent=da
                ab.BackgroundColor3=Color3.new(0.176471,0.176471,0.176471)ab.Position=UDim2.new(0,0,0.158377,0)
                ab.Size=UDim2.new(0,370,0,44)ab.Font=Enum.Font.ArialBold;ab.Text="Status: Active"
                ab.TextColor3=Color3.new(0,1,1)ab.TextSize=20;local bb=game:service'VirtualUser'
                game:service'Players'.LocalPlayer.Idled:connect(function()
                bb:CaptureController()bb:ClickButton2(Vector2.new())
                ab.Text="Roblox Tried to kick you but we didnt let them kick you :D"wait(2)ab.Text="Status : Active"end)

                local ReplicatedStorage = game:GetService("ReplicatedStorage")
                local RF = ReplicatedStorage:WaitForChild("RemoteFunctions")

                local PlaceDifficultyVote = RF:WaitForChild("PlaceDifficultyVote")
                local PlaceUnit = RF:WaitForChild("PlaceUnit")
                local UpgradeUnit = RF:WaitForChild("UpgradeUnit")
                local RestartGame = RF:WaitForChild("RestartGame")

                local Players = game:GetService("Players")
                local player = Players.LocalPlayer
                local cashValue = player:WaitForChild("leaderstats"):WaitForChild("Cash")

                -- Цены
                local placeCost = 300
                local upgradeCosts = {
                    [2] = 400,
                    [3] = 500,
                    [4] = 700,
                    [5] = 1500,
                }

                -- Функция ожидания денег
                local function waitForCash(amount)
                    while tonumber(cashValue.Value) < amount do
                        task.wait(0.1)
                    end
                end

                -- Функция апгрейда до нужного уровня
                local function upgradeToLevel(unitId, targetLevel)
                    for level = 5, targetLevel do
                        waitForCash(upgradeCosts[level])
                        local id = workspace.Map.Entities.unit_potato:GetAttribute("ID")
                        local args = {
                            unitId
                        }
                        game:GetService("ReplicatedStorage"):WaitForChild("RemoteFunctions"):WaitForChild("UpgradeUnit"):InvokeServer(unpack(args))

                        print("Upgraded unit ID "..unitId.." to level "..level)
                    end
                end

                -- Получаем реальные unitId всех помидоров на карте
                local function getPotUnitIds()
                    local ids = {}
                    for _, obj in ipairs(workspace.Map.Entities:GetChildren()) do
                        if obj.Name == "unit_potato" and obj:GetAttribute("ID") then
                            table.insert(ids, obj:GetAttribute("ID"))
                        end
                    end
                    return ids
                end

                -- Голосуем за лёгкую сложность 
                local args = {[1] = "dif_easy"}
                game:GetService("ReplicatedStorage"):WaitForChild("RemoteFunctions"):WaitForChild("PlaceDifficultyVote"):InvokeServer(unpack(args))
                task.wait(6) -- ждём 6 секунд

                -- Позиции для постановки потейтиков
                local positions = {
                    Vector3.new(-335.38665771484375, 61.68030548095703, -122.65438842773438),
                    Vector3.new(-334.7037048339844, 61.68030548095703, -205.344970703125),
                    Vector3.new(-335.3570251464844, 61.68030548095703, -120.77676391601562),
                }

                local placedPotIds = {}
                local args = {
                    [1] = 2
                }
                
                game:GetService("ReplicatedStorage"):WaitForChild("RemoteFunctions"):WaitForChild("ChangeTickSpeed"):InvokeServer(unpack(args))
                -- Ставим помидоры по 5 штук и апгрейдим их до 2 уровня
                for i, pos in ipairs(positions) do
                    waitForCash(placeCost)
                local args = {
                    [1] = "y"
                }
                
                game:GetService("ReplicatedStorage"):WaitForChild("RemoteFunctions"):WaitForChild("SkipWave"):InvokeServer(unpack(args))

                    local args = {
                        "unit_potato",
                        {
                            Valid = true,
                            Rotation = 180,
                            CF = CFrame.new(pos.X, pos.Y, pos.Z, -1,0,-8.742e-08, 0,1,0, 8.742e-08,0,-1),
                            Position = pos
                        }
                    }
                    PlaceUnit:InvokeServer(unpack(args))
                    task.wait(0.1) -- даем серверу немного времени

                    -- Получаем ID последнего поставленного потейтика
                    local ids = getPotUnitIds()
                    for _, id in ipairs(ids) do
                        if not table.find(placedPotIds, id) then
                            table.insert(placedPotIds, id)
                        end
                    end

                    -- Каждые 5 помидоров апгрейдим их до 2 уровня
                    if i % 5 == 0 then
                        for j = i-4, i do
                            local id = placedPotIds[j]
                            upgradeToLevel(id, 2)
                        end
                    end
                end

                -- Апгрейдим все помидоры до 5 уровня
                for _, id in ipairs(placedPotIds) do
                    upgradeToLevel(id, 5)
                end
            end)

        if success then
            local player = game.Players.LocalPlayer

        -- Путь к кнопке
        local againButton = player:WaitForChild("PlayerGui")
            :WaitForChild("GameGui")
            :WaitForChild("Screen")
            :WaitForChild("Middle")
            :WaitForChild("GameEnd")
            :WaitForChild("Items")
            :WaitForChild("Frame")
            :WaitForChild("Actions")
            :WaitForChild("Items")
            :WaitForChild("Again")

        -- Ждём, пока кнопка станет видимой
        repeat
            task.wait(0.1)
        until againButton.Visible

        -- Нажимаем на кнопку
        game:GetService("ReplicatedStorage"):WaitForChild("RemoteFunctions"):WaitForChild("RestartGame"):InvokeServer()
        print("Кнопка 'Again' нажата!")

            print("Скрипт выполнен успешно!")
            task.delay(2, runScript)
        else

            warn("Произошла критическая ошибка: "..err)
            warn("Произошла критическая ошибка: "..err)
            warn("Произошла критическая ошибка: "..err)
            warn("Произошла критическая ошибка: "..err)
            warn("Произошла критическая ошибка: "..err)
            warn("Произошла критическая ошибка: "..err)

            local TeleportService = game:GetService("TeleportService")
            local PlaceId = 108533757090220

            TeleportService:Teleport(PlaceId, game.Players.LocalPlayer)

            task.delay(15, GeneralRunScript)

            -- Здесь логика для else, если что-то пошло не так
            -- или можно повторить попытку, выйти из функции и т.д.
        end
    end

    -- запуск
    runScript()
