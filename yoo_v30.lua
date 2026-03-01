-- [[ MADE BY IVAN | YOO SOFTWARE V30 + AUTO-OPEN LINK ]] --

local CorrectKey = "8888833390AbcIdg$8WoqNs729KsnwUsjw82"
local KeyLink = "https://t.me/scriptettd_bot?start=tasklist319" -- Твоя новая ссылка
local TG_Channel = "https://t.me/chillwsoft"

-- [[ ОКНО ПРОВЕРКИ КЛЮЧА ]] --
local KeyGui = Instance.new("ScreenGui", game:GetService("CoreGui"))
local KeyMain = Instance.new("Frame", KeyGui)
KeyMain.Size = UDim2.new(0, 300, 0, 240)
KeyMain.Position = UDim2.new(0.5, -150, 0.5, -120)
KeyMain.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
KeyMain.Active = true
KeyMain.Draggable = true
Instance.new("UICorner", KeyMain)

local KeyStroke = Instance.new("UIStroke", KeyMain)
KeyStroke.Thickness = 2
KeyStroke.Color = Color3.new(0, 0.8, 1)

local KeyTitle = Instance.new("TextLabel", KeyMain)
KeyTitle.Size = UDim2.new(1, 0, 0, 45)
KeyTitle.Text = "IVAN SOFTWARE | KEY SYSTEM"
KeyTitle.TextColor3 = Color3.new(1, 1, 1)
KeyTitle.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
KeyTitle.Font = Enum.Font.GothamBold
Instance.new("UICorner", KeyTitle)

-- ИКОНКА ТЕЛЕГРАМ
local TG_Btn = Instance.new("ImageButton", KeyMain)
TG_Btn.Size = UDim2.new(0, 32, 0, 32)
TG_Btn.Position = UDim2.new(0.5, -16, 0.82, 0)
TG_Btn.Image = "rbxassetid://15112533031" 
TG_Btn.BackgroundTransparency = 1

local TG_Label = Instance.new("TextLabel", KeyMain)
TG_Label.Size = UDim2.new(1, 0, 0, 20)
TG_Label.Position = UDim2.new(0, 0, 0.72, 0)
TG_Label.Text = "JOIN TELEGRAM"
TG_Label.TextColor3 = Color3.new(0, 0.7, 1)
TG_Label.Font = Enum.Font.GothamBold
TG_Label.BackgroundTransparency = 1

local KeyBox = Instance.new("TextBox", KeyMain)
KeyBox.Size = UDim2.new(0.8, 0, 0, 35)
KeyBox.Position = UDim2.new(0.1, 0, 0.28, 0)
KeyBox.PlaceholderText = "Paste Key Here..."
KeyBox.Text = ""
KeyBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
KeyBox.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UICorner", KeyBox)

local GetKeyBtn = Instance.new("TextButton", KeyMain)
GetKeyBtn.Size = UDim2.new(0.35, 0, 0, 35)
GetKeyBtn.Position = UDim2.new(0.1, 0, 0.5, 0)
GetKeyBtn.Text = "GET KEY"
GetKeyBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
GetKeyBtn.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UICorner", GetKeyBtn)

local CheckBtn = Instance.new("TextButton", KeyMain)
CheckBtn.Size = UDim2.new(0.35, 0, 0, 35)
CheckBtn.Position = UDim2.new(0.55, 0, 0.5, 0)
CheckBtn.Text = "CHECK"
CheckBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
CheckBtn.TextColor3 = Color3.new(1, 1, 1)
Instance.new("UICorner", CheckBtn)

-- [[ ЛОГИКА АВТО-ОТКРЫТИЯ ]] --
GetKeyBtn.MouseButton1Click:Connect(function()
    -- Копируем на всякий случай, если браузер не откроется
    if setclipboard then setclipboard(KeyLink) end
    
    -- Пытаемся открыть ссылку напрямую
    game:GetService("GuiService"):OpenBrowserWindow(KeyLink)
    
    GetKeyBtn.Text = "OPENING..."
    wait(2)
    GetKeyBtn.Text = "GET KEY"
end)

TG_Btn.MouseButton1Click:Connect(function()
    if setclipboard then setclipboard(TG_Channel) end
    game:GetService("GuiService"):OpenBrowserWindow(TG_Channel)
    TG_Label.Text = "LINK COPIED!"
    wait(2)
    TG_Label.Text = "JOIN TELEGRAM"
end)

CheckBtn.MouseButton1Click:Connect(function()
    if KeyBox.Text == CorrectKey then
        KeyGui:Destroy()
        StartSoftware()
    else
        CheckBtn.Text = "WRONG!"
        KeyStroke.Color = Color3.new(1, 0, 0)
        wait(2)
        CheckBtn.Text = "CHECK"
        KeyStroke.Color = Color3.new(0, 0.8, 1)
    end
end)

-- [[ ФУНКЦИЯ СОФТА ]] --
function StartSoftware()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local UserInputService = game:GetService("UserInputService")
    local LP = Players.LocalPlayer
    local Camera = workspace.CurrentCamera

    _G.Aim = true
    _G.Fov = 150
    _G.Esp = true
    _G.Speed = 16
    _G.Jump = 50
    _G.NoClip = false
    _G.Fly = false
    _G.InfJump = true
    _G.SkyBridge = false
    _G.AutoHeal = true

    local Circle = Drawing.new("Circle")
    Circle.Thickness = 2
    Circle.NumSides = 64
    Circle.Visible = true
    Circle.Filled = false

    local ScreenGui = Instance.new("ScreenGui", game:GetService("CoreGui"))
    local Main = Instance.new("Frame", ScreenGui)
    Main.Size = UDim2.new(0, 240, 0, 580)
    Main.Position = UDim2.new(0.05, 0, 0.15, 0)
    Main.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
    Main.Active = true
    Main.Draggable = true
    Instance.new("UICorner", Main)

    local UIStroke = Instance.new("UIStroke", Main)
    UIStroke.Thickness = 3

    local Title = Instance.new("TextLabel", Main)
    Title.Size = UDim2.new(1, 0, 0, 45)
    Title.Text = "BY IVAN | YOO V30"
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 20
    Title.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    Instance.new("UICorner", Title)

    local function Btn(txt, y, cb)
        local b = Instance.new("TextButton", Main)
        b.Size = UDim2.new(0.9, 0, 0, 32)
        b.Position = UDim2.new(0.05, 0, 0, y)
        b.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        b.Text = txt
        b.TextColor3 = Color3.new(1, 1, 1)
        Instance.new("UICorner", b)
        b.MouseButton1Click:Connect(function() cb(b) end)
    end

    Btn("AIM: RAGE ON/OFF", 55, function() _G.Aim = not _G.Aim end)
    Btn("FOV +50", 95, function() _G.Fov = _G.Fov + 50 end)
    Btn("FOV -50", 130, function() _G.Fov = _G.Fov - 50 end)
    Btn("SPEED: TOGGLE", 165, function() _G.Speed = (_G.Speed == 100 and 16 or 100) end)
    Btn("JUMP: TOGGLE", 200, function() _G.Jump = (_G.Jump == 150 and 50 or 150) end)
    Btn("FLY: ON/OFF", 235, function() _G.Fly = not _G.Fly end)
    Btn("NO CLIP: ON/OFF", 270, function() _G.NoClip = not _G.NoClip end)
    Btn("ESP: ON/OFF", 305, function() _G.Esp = not _G.Esp end)
    Btn("GIVE SKY BRIDGE", 340, function()
        local t = Instance.new("Tool", LP.Backpack)
        t.Name = "SKY WALKER [BY IVAN]"
        t.RequiresHandle = false
        t.Equipped:Connect(function() _G.SkyBridge = true end)
        t.Unequipped:Connect(function() _G.SkyBridge = false end)
    end)
    Btn("INFINITE JUMP: ON", 375, function() _G.InfJump = not _G.InfJump end)

    RunService.RenderStepped:Connect(function()
        local hue = tick() % 5 / 5
        local color = Color3.fromHSV(hue, 1, 1)
        UIStroke.Color = color
        Title.TextColor3 = color
        Circle.Color = color
        Circle.Radius = _G.Fov
        Circle.Position = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
        Circle.Visible = _G.Aim

        if LP.Character and LP.Character:FindFirstChild("Humanoid") then
            LP.Character.Humanoid.WalkSpeed = _G.Speed
            LP.Character.Humanoid.JumpPower = _G.Jump
        end

        if _G.Aim then
            local target = nil
            local dist = _G.Fov
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LP and p.Character and p.Character:FindFirstChild("Head") then
                    local pos, vis = Camera:WorldToViewportPoint(p.Character.Head.Position)
                    if vis then
                        local m = (Vector2.new(pos.X, pos.Y) - Circle.Position).Magnitude
                        if m < dist then dist = m target = p.Character.Head end
                    end
                end
            end
            if target then Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, target.Position) end
        end

        if _G.Esp then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LP and p.Character then
                    local h = p.Character:FindFirstChild("IvanESP") or Instance.new("Highlight", p.Character)
                    h.Name = "IvanESP"
                    h.FillColor = color
                end
            end
        end
        
        if _G.NoClip and LP.Character then
            for _, p in pairs(LP.Character:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end

        if _G.SkyBridge and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
            local p = Instance.new("Part", workspace)
            p.Size = Vector3.new(6, 0.5, 6)
            p.Anchored = true
            p.Position = LP.Character.HumanoidRootPart.Position - Vector3.new(0, 3.5, 0)
            p.Color = color
            p.Material = Enum.Material.Neon
            game.Debris:AddItem(p, 2)
        end
    end)

    UserInputService.JumpRequest:Connect(function()
        if _G.InfJump and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
            LP.Character.HumanoidRootPart.Velocity = Vector3.new(0, _G.Jump, 0)
        end
    end)
end
