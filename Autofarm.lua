-- [[ УЛЬТРА-СБОРКА: ОБОЙТИ ВСЕ БЛОКИРОВКИ ]] --

local p = game:GetService("Players").LocalPlayer
local cg = game:GetService("CoreGui")

-- Полная очистка старых окон
if cg:FindFirstChild("FixGG2") then cg.FixGG2:Destroy() end
if p.PlayerGui:FindFirstChild("FixGG2") then p.PlayerGui.FixGG2:Destroy() end

-- Создаем GUI напрямую в CoreGui
local s = Instance.new("ScreenGui")
s.Name = "FixGG2"
s.ResetOnSpawn = false
s.Parent = cg

-- Красивое белое окно
local f = Instance.new("Frame", s)
f.Size = UDim2.new(0, 230, 0, 120)
f.Position = UDim2.new(0.5, -115, 0.4, -60)
f.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
f.BorderSizePixel = 0
f.Active = true
f.Draggable = true

local c1 = Instance.new("UICorner", f)
c1.CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke", f)
stroke.Color = Color3.fromRGB(220, 220, 220)
stroke.Thickness = 2

-- Заголовок
local t = Instance.new("TextLabel", f)
t.Size = UDim2.new(1, 0, 0, 40)
t.BackgroundTransparency = 1
t.Text = "Grow & Garden 2"
t.Font = Enum.Font.GothamBold
t.TextSize = 16
t.TextColor3 = Color3.fromRGB(50, 50, 50)

-- Кнопка
local b = Instance.new("TextButton", f)
b.Size = UDim2.new(0, 190, 0, 45)
b.Position = UDim2.new(0.5, -95, 0.5, -5)
b.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
b.Font = Enum.Font.GothamMedium
b.Text = "Автосбор: ВЫКЛ"
b.TextSize = 14
b.TextColor3 = Color3.fromRGB(120, 120, 120)
b.BorderSizePixel = 0

local c2 = Instance.new("UICorner", b)
c2.CornerRadius = UDim.new(0, 8)

local act = false

-- Логика кнопки
b.MouseButton1Click:Connect(function()
    act = not act
    if act then
        b.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
        b.TextColor3 = Color3.fromRGB(255, 255, 255)
        b.Text = "Автосбор: ВКЛ"
    else
        b.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
        b.TextColor3 = Color3.fromRGB(120, 120, 120)
        b.Text = "Автосбор: ВЫКЛ"
    end
end)

-- [[ ТОТАЛЬНО БЕЗОПАСНЫЙ ФАРМ БЕЗ ВКЛАДОК ]] --
task.spawn(function()
    while true do
        task.wait(0.2)
        if act and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = p.Character.HumanoidRootPart
            
            for _, v in ipairs(workspace:GetDescendants()) do
                if not act then break end
                
                if v:IsA("ProximityPrompt") then
                    local part = v.Parent
                    if part and part:IsA("BasePart") then
                        -- Дистанция 25 блоков
                        if (part.Position - hrp.Position).Magnitude < 25 then
                            
                            -- Жёсткий фильтр от спама вкладками магазинов
                            local n = string.lower(part.Name)
                            local t1 = string.lower(v.ObjectText or "")
                            local t2 = string.lower(v.ActionText or "")
                            
                            if not (string.find(n, "shop") or string.find(n, "npc") or 
                                    string.find(n, "sell") or string.find(n, "buy") or 
                                    string.find(t1, "shop") or string.find(t2, "buy") or 
                                    string.find(t2, "talk")) then
                                    
                                if fireproximityprompt then
                                    fireproximityprompt(v)
                                else
                                    v:InputHoldBegin()
                                    task.wait(0.01)
                                    v:InputHoldEnd()
                                end
                            end
                            
                        end
                    end
                end
            end
        end
    end
end)

