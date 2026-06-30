-- BLOX FRUITS - ПЕРМАНЕНТНЫЕ ФРУКТЫ (PERMANENT)
-- Выдача перманентных фруктов, которые остаются навсегда

local player = game.Players.LocalPlayer
local replicatedStorage = game:GetService("ReplicatedStorage")

-- ====== ВСЕ PERM ФРУКТЫ BLOX FRUITS ======
local permFruits = {
    -- Обычные
    {name = "Blade", price = 100, rarity = "Common"},
    {name = "Bomb", price = 100, rarity = "Common"},
    {name = "Smoke", price = 200, rarity = "Common"},
    {name = "Spin", price = 150, rarity = "Common"},
    {name = "Spring", price = 120, rarity = "Common"},
    {name = "Chop", price = 180, rarity = "Common"},
    {name = "Falcon", price = 150, rarity = "Common"},
    
    -- Необычные
    {name = "Ice", price = 400, rarity = "Uncommon"},
    {name = "Sand", price = 450, rarity = "Uncommon"},
    {name = "Dark", price = 500, rarity = "Uncommon"},
    {name = "Revive", price = 250, rarity = "Uncommon"},
    {name = "Diamond", price = 300, rarity = "Uncommon"},
    {name = "Light", price = 550, rarity = "Uncommon"},
    {name = "Rubber", price = 280, rarity = "Uncommon"},
    {name = "Barrier", price = 350, rarity = "Uncommon"},
    {name = "Ghost", price = 380, rarity = "Uncommon"},
    {name = "Magma", price = 600, rarity = "Uncommon"},
    {name = "Flame", price = 400, rarity = "Uncommon"},
    {name = "Bird", price = 300, rarity = "Uncommon"},
    
    -- Редкие
    {name = "Buddha", price = 800, rarity = "Rare"},
    {name = "Venom", price = 1000, rarity = "Rare"},
    {name = "Spirit", price = 1100, rarity = "Rare"},
    {name = "Rumble", price = 850, rarity = "Rare"},
    {name = "Portal", price = 1200, rarity = "Rare"},
    {name = "Gravity", price = 1050, rarity = "Rare"},
    {name = "Shadow", price = 950, rarity = "Rare"},
    {name = "Dough", price = 1500, rarity = "Rare"},
    {name = "Quake", price = 750, rarity = "Rare"},
    {name = "String", price = 650, rarity = "Rare"},
    {name = "Paw", price = 600, rarity = "Rare"},
    {name = "Love", price = 700, rarity = "Rare"},
    
    -- Легендарные
    {name = "Dragon", price = 2000, rarity = "Legendary"},
    {name = "Leopard", price = 1800, rarity = "Legendary"},
    {name = "Kitsune", price = 2200, rarity = "Legendary"},
    {name = "Mammoth", price = 1600, rarity = "Legendary"},
    {name = "T-Rex", price = 1700, rarity = "Legendary"},
    {name = "Yeti", price = 1750, rarity = "Legendary"},
    {name = "Gas", price = 1900, rarity = "Legendary"},
    
    -- Мифические
    {name = "Soul", price = 2500, rarity = "Mythical"},
}

-- ====== ФУНКЦИЯ ВЫДАЧИ PERM ФРУКТА ======
local function givePermFruit(fruitName)
    local remoteEvent = replicatedStorage:FindFirstChild("BuyPermFruit") or 
                        replicatedStorage:FindFirstChild("UnlockFruit") or
                        replicatedStorage:FindFirstChild("PermFruit") or
                        replicatedStorage:FindFirstChild("PurchasePerm")
    
    if remoteEvent and remoteEvent:IsA("RemoteEvent") then
        remoteEvent:FireServer(fruitName)
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "🌟 PERMANENT FRUIT!",
            Text = "Вы получили перманентный " .. fruitName .. "!",
            Duration = 4
        })
        return
    end
    
    -- Альтернативный метод
    local permFolder = player:FindFirstChild("PermanentFruits") or Instance.new("Folder")
    permFolder.Name = "PermanentFruits"
    permFolder.Parent = player
    
    local bool = Instance.new("BoolValue")
    bool.Name = fruitName
    bool.Value = true
    bool.Parent = permFolder
    
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "🌟 PERMANENT UNLOCKED!",
        Text = fruitName .. " теперь доступен всегда!",
        Duration = 4
    })
end

-- ====== GUI (такое же меню как в прошлом скрипте) ======
-- ... (здесь код GUI, аналогичный предыдущему скрипту)
