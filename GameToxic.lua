local function runScript()
    local success, err = pcall(function()
        -- 🟢 Анти-AFK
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

        -- 🟢 Настройки
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local RF = ReplicatedStorage:WaitForChild("RemoteFunctions")

        local PlaceDifficultyVote = RF:WaitForChild("PlaceDifficultyVote")
        local PlaceUnit = RF:WaitForChild("PlaceUnit")
        local UpgradeUnit = RF:WaitForChild("UpgradeUnit")
        local RestartGame = RF:WaitForChild("RestartGame")

        local Players = game:GetService("Players")
        local player = Players.LocalPlayer
        local cashValue = player:WaitForChild("leaderstats"):WaitForChild("Cash")

        local placeCost = 100
                local upgradeCosts = {
                    [2] = 125,
                    [3] = 175,
                    [4] = 350,
                    [5] = 500,
                }
        -- 🟢 Ожидание денег
        local function parseCash(value)
            if typeof(value) == "string" then
                value = value:gsub(",", "") -- убираем запятые
            end
            return tonumber(value)
        end

        local function waitForCash(amount)
            while cashValue.Value == nil or parseCash(cashValue.Value) < amount do
                task.wait(1)
            end
        end
        -- Функция апгрейда до нужного уровня
                local function upgradeToLevel(unitId, targetLevel)
                    for level = 2, targetLevel do
                        waitForCash(upgradeCosts[level])
                        local id = workspace.Map.Entities.unit_tomato_plant:GetAttribute("ID")
                        local args = {
                            unitId
                        }
                        game:GetService("ReplicatedStorage"):WaitForChild("RemoteFunctions"):WaitForChild("UpgradeUnit"):InvokeServer(unpack(args))

                        print("Upgraded unit ID "..unitId.." to level "..level)
                    end
                end



        -- 🟢 Получение ID юнитов
        local function getPotUnitIds()
            local ids = {}
            for _, obj in ipairs(workspace.Map.Entities:GetChildren()) do
                if obj.Name == "unit_tomato_plant" and obj:GetAttribute("ID") then
                    table.insert(ids, obj:GetAttribute("ID"))
                end
            end
            return ids
        end

        -- Голосуем за лёгкую сложность
        local args = { [1] = "dif_easy" }
        PlaceDifficultyVote:InvokeServer(unpack(args))
        task.wait(6)

        -- 🟢 Позиции
        local positions = {
            Vector3.new(-3.3887438774108887, 1.9999998807907104, 322.5410461425781),
            Vector3.new(-26.290180206298828, 1.9999998807907104, 315.7111511230469),
            Vector3.new(-26.308082580566406, 1.9999998807907104, 287.5640869140625),
            Vector3.new(9.802993774414062, 1.9999998807907104, 270.9129638671875),
            Vector3.new(-0.6777544021606445, 1.9999998807907104, 223.0260009765625),
            Vector3.new(7.195671081542969, 1.9999998807907104, 271.4692687988281),
            Vector3.new(4.251102447509766, 1.9999998807907104, 271.62738037109375),
            Vector3.new(1.9731159210205078, 1.9999998807907104, 223.4275360107422),
            Vector3.new(-0.32542991638183594, 1.9999998807907104, 225.4736785888672),
            Vector3.new(-19.22055435180664, 1.9999998807907104, 306.77276611328125),
            Vector3.new(-17.009422302246094, 1.9999998807907104, 293.9163513183594),
            Vector3.new(-21.176088333129883, 1.9999998807907104, 305.6023864746094),
            Vector3.new(-20.46596908569336, 1.9999998807907104, 294.5592956542969),
            Vector3.new(13.05600357055664, 1.9999998807907104, 272.0992126464844),
            Vector3.new(-2.8505029678344727, 1.9999998807907104, 224.34500122070312),
            Vector3.new(1.3107185363769531, 1.9999998807907104, 271.6754150390625),

        }

        local placedPotIds = {}
        local args = {
                    [1] = 2
                }
                
                game:GetService("ReplicatedStorage"):WaitForChild("RemoteFunctions"):WaitForChild("ChangeTickSpeed"):InvokeServer(unpack(args))

        -- 🟢 Основной цикл: ставим и качаем сразу до 5 уровня
        for _, pos in ipairs(positions) do
            waitForCash(placeCost)

            local args = {
                "unit_tomato_plant",
                {
                    Valid = true,
                    Rotation = 180,
                    CF = CFrame.new(pos.X, pos.Y, pos.Z, -1, 0, -8.742e-08, 0, 1, 0, 8.742e-08, 0, -1),
                    Position = pos
                }
            }
            PlaceUnit:InvokeServer(unpack(args))
            task.wait(0.2)

            -- Получаем ID нового юнита
            local ids = getPotUnitIds()
            for _, id in ipairs(ids) do
                if not table.find(placedPotIds, id) then
                    table.insert(placedPotIds, id)
                                                                        local args = {
                                                                        [1] = "y"
                                                                    }
                                                                    
                                                                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteFunctions"):WaitForChild("SkipWave"):InvokeServer(unpack(args))
                    upgradeToLevel(id, 5) -- качаем сразу до 5
                end
            end
        end
    end)

    -- 🟢 Если всё успешно
    if success then
        local player = game.Players.LocalPlayer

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

        repeat
            task.wait(0.1)
        until againButton.Visible

        game:GetService("ReplicatedStorage"):WaitForChild("RemoteFunctions"):WaitForChild("RestartGame"):InvokeServer()
        print("Кнопка 'Again' нажата!")

        print("Скрипт выполнен успешно!")
        task.delay(2, function()
        runScript()
        end)

    else
        warn("Произошла критическая ошибка: " .. err)

        local TeleportService = game:GetService("TeleportService")
        local PlaceId = 108533757090220
        TeleportService:Teleport(PlaceId, game.Players.LocalPlayer)

    end
end

-- 🚀 Запуск
runScript()
