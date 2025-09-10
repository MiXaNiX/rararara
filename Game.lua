-- Функция основного игрового процесса
local function runGame()
    local player = game.Players.LocalPlayer
    local cashValue = player:WaitForChild("leaderstats"):WaitForChild("Cash")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local RF = ReplicatedStorage:WaitForChild("RemoteFunctions")
    local PlaceUnit = RF:WaitForChild("PlaceUnit")
    local UpgradeUnit = RF:WaitForChild("UpgradeUnit")
    local PlaceDifficultyVote = RF:WaitForChild("PlaceDifficultyVote")
    local RestartGame = RF:WaitForChild("RestartGame")

    -- Ждём появления карты
    local map = workspace:WaitForChild("Map")
    local entities = map:WaitForChild("Entities")

    -- Голосуем за лёгкую сложность
    PlaceDifficultyVote:InvokeServer("dif_easy")
    task.wait(6)

    -- Позиции помидоров
    local positions = {
        Vector3.new(-331.149,61.680,-133.768),
        Vector3.new(-327.413,61.680,-134.115),
        -- ... добавь все остальные позиции
    }

    local placedTomatoIds = {}

    local function waitForCash(amount)
        while cashValue.Value < amount do task.wait(0.1) end
    end

    local function upgradeToLevel(unitId, level)
        for lvl = 2, level do
            waitForCash({[2]=125,[3]=175,[4]=350,[5]=500}[lvl])
            UpgradeUnit:InvokeServer(unitId)
        end
    end

    local function getTomatoIds()
        local ids = {}
        for _, obj in ipairs(entities:GetChildren()) do
            if obj.Name == "unit_tomato_plant" and obj:GetAttribute("ID") then
                table.insert(ids, obj:GetAttribute("ID"))
            end
        end
        return ids
    end

    -- Ставим помидоры и апгрейдим
    for i, pos in ipairs(positions) do
        waitForCash(100)
        PlaceUnit:InvokeServer("unit_tomato_plant",{Valid=true,Position=pos})
        local ids = getTomatoIds()
        for _, id in ipairs(ids) do
            if not table.find(placedTomatoIds,id) then table.insert(placedTomatoIds,id) end
        end
        if i % 5 == 0 then
            for j=i-4,i do upgradeToLevel(placedTomatoIds[j],2) end
        end
    end

    for _, id in ipairs(placedTomatoIds) do
        upgradeToLevel(id,5)
    end

    -- Ждём кнопку Again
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

    repeat task.wait(0.1) until againButton.Visible
    RestartGame:InvokeServer()
    task.delay(2, runGame)
end

runGame()
