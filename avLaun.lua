-- [[ УБИЙЦА VS ШЕРИФ - МЕГА СКРИПТ (200 МЕТРОВ ESP + КНОПКА) ]]
-- Меню НЕ пропадает! Кнопка всегда на экране!

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- [[ НАСТРОЙКИ ]]
local Settings = {
    ESP = true,
    Aimbot = true,
    InfiniteAmmo = true,
    Wallhack = true,
    Speed = true,
    TeleportToEnemy = false,
}

-- [[ ПЕРЕМЕННЫЕ ]]
local ESPObjects = {}
local MenuOpen = true

-- [[ СОЗДАНИЕ GUI ]]
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MegaMenu"
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

-- ===== КНОПКА ОТКРЫТИЯ МЕНЮ (ВСЕГДА НА ЭКРАНЕ) =====
local OpenButton = Instance.new("TextButton")
OpenButton.Size = UDim2.new(0, 60, 0, 60)
OpenButton.Position = UDim2.new(0.01, 10, 0.85, 0) -- Левая нижняя часть экрана
OpenButton.BackgroundColor3 = Color3.fromRGB(200, 50, 200)
OpenButton.BackgroundTransparency = 0.2
OpenButton.BorderSizePixel = 3
OpenButton.BorderColor3 = Color3.fromRGB(255, 100, 255)
OpenButton.Text = "⚡"
OpenButton.TextColor3 = Color3.fromRGB(255, 255, 255)
OpenButton.TextScaled = true
OpenButton.Font = Enum.Font.GothamBold
OpenButton.ClipsDescendants = true
OpenButton.Parent = ScreenGui

-- Анимация кнопки (пульсация)
spawn(function()
    while wait(0.5) do
        for i = 1, 10 do
            OpenButton.BackgroundTransparency = 0.2 + (i/50)
            wait(0.05)
        end
        for i = 10, 1, -1 do
            OpenButton.BackgroundTransparency = 0.2 + (i/50)
            wait(0.05)
        end
    end
end)

-- Тултип для кнопки
local Tooltip = Instance.new("TextLabel")
Tooltip.Size = UDim2.new(0, 120, 0, 25)
Tooltip.Position = UDim2.new(0, 70, 0, 15)
Tooltip.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Tooltip.BackgroundTransparency = 0.5
Tooltip.Text = "Открыть меню"
Tooltip.TextColor3 = Color3.fromRGB(255, 255, 255)
Tooltip.TextScaled = true
Tooltip.Font = Enum.Font.Gotham
Tooltip.Visible = false
Tooltip.Parent = OpenButton

OpenButton.MouseEnter:Connect(function()
    Tooltip.Visible = true
end)
OpenButton.MouseLeave:Connect(function()
    Tooltip.Visible = false
end)

-- ===== ОСНОВНОЕ МЕНЮ =====
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 350, 0, 480)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -240)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 30)
MainFrame.BackgroundTransparency = 0.1
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(100, 50, 200)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = true
MainFrame.Parent = ScreenGui

-- Градиент
local Gradient = Instance.new("UIGradient")
Gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 10, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 20, 70))
})
Gradient.Parent = MainFrame

-- Заголовок
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundColor3 = Color3.fromRGB(80, 30, 150)
Title.BackgroundTransparency = 0.3
Title.Text = "⚡ VIP МЕНЮ ⚡"
Title.TextColor3 = Color3.fromRGB(255, 215, 0)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = MainFrame

-- Инфо строка
local SubTitle = Instance.new("TextLabel")
SubTitle.Size = UDim2.new(1, 0, 0, 25)
SubTitle.Position = UDim2.new(0, 0, 0, 50)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "ESP 200м | Нажми INSERT или кнопку"
SubTitle.TextColor3 = Color3.fromRGB(150, 150, 200)
SubTitle.TextScaled = true
SubTitle.Font = Enum.Font.Gotham
SubTitle.Parent = MainFrame

-- [[ ФУНКЦИЯ СОЗДАНИЯ КНОПОК ]]
local function CreateButton(text, settingName, yPos)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0.85, 0, 0, 40)
    Button.Position = UDim2.new(0.075, 0, 0, yPos)
    Button.BackgroundColor3 = Color3.fromRGB(35, 35, 60)
    Button.BorderSizePixel = 1
    Button.BorderColor3 = Color3.fromRGB(70, 70, 120)
    Button.Text = text
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.TextScaled = true
    Button.Font = Enum.Font.Gotham
    Button.Parent = MainFrame
    
    Button.MouseEnter:Connect(function()
        Button.BackgroundColor3 = Color3.fromRGB(50, 50, 80)
    end)
    Button.MouseLeave:Connect(function()
        if Settings[settingName] then
            Button.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        else
            Button.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
        end
    end)
    
    if Settings[settingName] then
        Button.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
    else
        Button.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    end
    
    Button.MouseButton1Click:Connect(function()
        if settingName == "TeleportToEnemy" then
            TeleportToEnemy()
            return
        end
        
        Settings[settingName] = not Settings[settingName]
        if Settings[settingName] then
            Button.Text = text:gsub("❌", "✅"):gsub("🔴", "🟢")
            Button.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        else
            Button.Text = text:gsub("✅", "❌"):gsub("🟢", "🔴")
            Button.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
        end
    end)
    
    return Button
end

-- Кнопки
CreateButton("🟢 ESP 200м (видеть всех)", "ESP", 85)
CreateButton("🟢 Aimbot (автонаведение)", "Aimbot", 130)
CreateButton("♾️ Бесконечные патроны", "InfiniteAmmo", 175)
CreateButton("👁️ Сквозь стены (рентген)", "Wallhack", 220)
CreateButton("🏃 Скорость 1.5x + прыжок", "Speed", 265)
CreateButton("🔄 Телепорт к врагу", "TeleportToEnemy", 310)

-- Статус игрока
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, 0, 0, 30)
StatusLabel.Position = UDim2.new(0, 0, 0, 370)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "✅ Игрок: " .. LocalPlayer.Name .. " | ESP: 200м"
StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
StatusLabel.TextScaled = true
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.Parent = MainFrame

-- Кнопка закрытия меню (крестик)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 35, 0, 35)
CloseBtn.Position = UDim2.new(1, -40, 0, 8)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.BorderSizePixel = 2
CloseBtn.BorderColor3 = Color3.fromRGB(255, 100, 100)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextScaled = true
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = MainFrame

CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    MenuOpen = false
end)

-- Кнопка открытия меню (из кнопки на экране)
OpenButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
    MenuOpen = MainFrame.Visible
end)

-- Открытие/закрытие по Insert
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.Insert then
        MainFrame.Visible = not MainFrame.Visible
        MenuOpen = MainFrame.Visible
    end
end)

-- [[ ОСНОВНЫЕ ФУНКЦИИ ]]

-- 1. ESP на 200 МЕТРОВ!
local function UpdateESP()
    local playerPos = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not playerPos then return end
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local char = player.Character
            local root = char:FindFirstChild("HumanoidRootPart")
            local humanoid = char:FindFirstChild("Humanoid")
            
            if root and humanoid and humanoid.Health > 0 then
                -- Проверка расстояния (200 МЕТРОВ!)
                local distance = (root.Position - playerPos.Position).Magnitude
                if distance > 200 then 
                    -- Если дальше 200 метров - скрываем ESP
                    if ESPObjects[player] and ESPObjects[player].Billboard then
                        ESPObjects[player].Billboard.Enabled = false
                    end
                    continue 
                end
                
                -- Создаём ESP если нет
                if not root:FindFirstChild("ESP_Billboard") then
                    local billboard = Instance.new("BillboardGui")
                    billboard.Name = "ESP_Billboard"
                    billboard.Size = UDim2.new(0, 250, 0, 60)
                    billboard.Adornee = root
                    billboard.AlwaysOnTop = true
                    billboard.ResetOnSpawn = false
                    billboard.Parent = root
                    
                    local label = Instance.new("TextLabel")
                    label.Size = UDim2.new(1, 0, 0.7, 0)
                    label.BackgroundTransparency = 1
                    label.Text = ""
                    label.TextColor3 = Color3.fromRGB(255, 0, 0)
                    label.TextScaled = true
                    label.Font = Enum.Font.GothamBold
                    label.Parent = billboard
                    
                    local healthBar = Instance.new("Frame")
                    healthBar.Size = UDim2.new(1, 0, 0.2, 0)
                    healthBar.Position = UDim2.new(0, 0, 0.7, 0)
                    healthBar.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
                    healthBar.BorderSizePixel = 0
                    healthBar.Parent = billboard
                    
                    -- Дистанция до врага
                    local distLabel = Instance.new("TextLabel")
                    distLabel.Size = UDim2.new(1, 0, 0.25, 0)
                    distLabel.Position = UDim2.new(0, 0, 0.75, 0)
                    distLabel.BackgroundTransparency = 1
                    distLabel.Text = math.floor(distance) .. "м"
                    distLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
                    distLabel.TextScaled = true
                    distLabel.Font = Enum.Font.Gotham
                    distLabel.Parent = billboard
                    
                    ESPObjects[player] = {
                        Billboard = billboard,
                        Label = label,
                        HealthBar = healthBar,
                        DistLabel = distLabel
                    }
                end
                
                -- Обновляем данные
                local esp = ESPObjects[player]
                if esp and esp.Billboard then
                    esp.Billboard.Enabled = true
                    local healthPercent = humanoid.Health / humanoid.MaxHealth
                    esp.Label.Text = player.Name .. " ❤️ " .. math.floor(humanoid.Health)
                    esp.Label.TextColor3 = humanoid.Health > 50 and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
                    esp.HealthBar.Size = UDim2.new(healthPercent, 0, 0.2, 0)
                    esp.HealthBar.BackgroundColor3 = healthPercent > 0.5 and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
                    esp.DistLabel.Text = math.floor(distance) .. "м"
                end
            end
        end
    end
    
    -- Удаляем ESP для вышедших игроков
    for player in pairs(ESPObjects) do
        if not Players:FindFirstChild(player.Name) then
            if ESPObjects[player].Billboard then
                ESPObjects[player].Billboard:Destroy()
            end
            ESPObjects[player] = nil
        end
    end
end

-- 2. Aimbot
local function GetClosestEnemy()
    local closest = nil
    local shortestDist = math.huge
    
    if not LocalPlayer.Character then return nil end
    local playerPos = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not playerPos then return nil end
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            local humanoid = player.Character:FindFirstChild("Humanoid")
            if root and humanoid and humanoid.Health > 0 then
                local distance = (root.Position - playerPos.Position).Magnitude
                if distance <= 200 then -- Только в радиусе 200м
                    local screenPos, onScreen = Camera:WorldToScreenPoint(root.Position)
                    if onScreen then
                        local dist = (Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)).Magnitude
                        if dist < shortestDist then
                            shortestDist = dist
                            closest = root
                        end
                    end
                end
            end
        end
    end
    return closest
end

-- 3. Бесконечные патроны
local function InfiniteAmmo()
    if LocalPlayer.Character then
        for _, tool in ipairs(LocalPlayer.Character:GetChildren()) do
            if tool:IsA("Tool") then
                local ammo = tool:FindFirstChild("Ammo")
                if ammo then ammo.Value = 999 end
                local magazine = tool:FindFirstChild("Magazine")
                if magazine then magazine.Value = 999 end
                local bullets = tool:FindFirstChild("Bullets")
                if bullets then bullets.Value = 999 end
            end
        end
    end
    for _, tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
        if tool:IsA("Tool") then
            local ammo = tool:FindFirstChild("Ammo")
            if ammo then ammo.Value = 999 end
            local magazine = tool:FindFirstChild("Magazine")
            if magazine then magazine.Value = 999 end
            local bullets = tool:FindFirstChild("Bullets")
            if bullets then bullets.Value = 999 end
        end
    end
end

-- 4. Сквозь стены
local function Wallhack()
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("Part") and v.Material ~= Enum.Material.Neon then
            if v.Transparency < 0.8 and v.CanCollide then
                v.Material = Enum.Material.ForceField
                v.Transparency = 0.5
            end
        end
    end
end

-- 5. Телепорт
function TeleportToEnemy()
    if not LocalPlayer.Character then return end
    local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    
    local target = nil
    local shortest = math.huge
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            local humanoid = player.Character:FindFirstChild("Humanoid")
            if root and humanoid and humanoid.Health > 0 then
                local dist = (root.Position - hrp.Position).Magnitude
                if dist < shortest and dist <= 200 then
                    shortest = dist
                    target = root
                end
            end
        end
    end
    
    if target then
        hrp.CFrame = target.CFrame + Vector3.new(0, 2, 2)
        wait(0.1)
        local humanoid = LocalPlayer.Character:FindFirstChild("Humanoid")
        if humanoid then humanoid.Jump = true end
    end
end

-- 6. Скорость
local function SetSpeed()
    if LocalPlayer.Character then
        local humanoid = LocalPlayer.Character:FindFirstChild("Humanoid")
        if humanoid then
            if Settings.Speed then
                humanoid.WalkSpeed = 25
                humanoid.JumpPower = 80
            else
                humanoid.WalkSpeed = 16
                humanoid.JumpPower = 50
            end
        end
    end
end

-- [[ ОСНОВНОЙ ЦИКЛ ]]
RunService.Heartbeat:Connect(function()
    if Settings.ESP then
        UpdateESP()
    else
        for player, esp in pairs(ESPObjects) do
            if esp.Billboard then
                esp.Billboard:Destroy()
            end
            ESPObjects[player] = nil
        end
    end
    
    if Settings.Aimbot then
        local target = GetClosestEnemy()
        if target then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Position)
        end
    end
    
    if Settings.InfiniteAmmo then InfiniteAmmo() end
    if Settings.Wallhack then Wallhack() end
    if Settings.Speed then SetSpeed() end
end)

-- Авто-телепорт
spawn(function()
    while wait(8) do
        if Settings.TeleportToEnemy and LocalPlayer.Character then
            TeleportToEnemy()
        end
    end
end)

-- Защита от вылета
LocalPlayer.CharacterAdded:Connect(function()
    print("🔄 Перерождение! Меню активно!")
end)

print("✅ СКРИПТ ЗАГРУЖЕН!")
print("⚡ ESP: 200 метров")
print("🟣 Кнопка открытия в левом нижнем углу")
print("⌨️ INSERT для открытия меню")
