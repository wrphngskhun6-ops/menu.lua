local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))()

local Window = Library:CreateWindow({
    Title = "เวียร์ เวียร์ ฮับ",
    Icon = "rbxassetid://7733960981",
    Author = "โดย คุณ",
    Folder = "WeirHub",
    Size = UDim2.fromOffset(520, 360),
    Transparent = true,
    Theme = "Dark",
    SideBarWidth = 200,
    HasOutline = true,
})

-- TAB
local MainTab = Window:Tab({
    Title = "เมนูหลัก",
    Icon = "home"
})

local PlayerTab = Window:Tab({
    Title = "ผู้เล่น",
    Icon = "user"
})

-- SECTION
local MainSection = MainTab:Section({
    Title = "ตัวเลือกหลัก"
})

local PlayerSection = PlayerTab:Section({
    Title = "จัดการผู้เล่น"
})

-- =========================
-- 🏃‍♂️ ระบบความเร็ว แก้ไขแล้ว | หยุดปุ๊บ กลับปั๊บ
-- =========================
local SpeedEnabled = false
local SpeedValue = 16
local NormalSpeed = 16 -- ค่าปกติของเกม

-- สร้างลูปเช็คความเร็วตลอดเวลา เพื่อให้คืนค่าทันทีเมื่อหยุด
task.spawn(function()
    while task.wait(0.05) do -- เช็คทุก 0.05 วินาที เร็วจนรู้สึกว่าทันที
        local player = game.Players.LocalPlayer
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            local hum = player.Character.Humanoid
            if SpeedEnabled then
                hum.WalkSpeed = SpeedValue
            else
                hum.WalkSpeed = NormalSpeed -- คืนค่าปกติทันทีเมื่อปิด
            end
        end
    end
end)

-- SPEED TOGGLE
MainSection:Toggle({
    Title = "เปิดใช้งานความเร็ว",
    Default = false,

    Callback = function(v)
        SpeedEnabled = v
        -- ตั้งค่าทันทีตอนกดปุ่ม
        local player = game.Players.LocalPlayer
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            player.Character.Humanoid.WalkSpeed = v and SpeedValue or NormalSpeed
        end
    end
})

-- SPEED SLIDER
MainSection:Slider({
    Title = "ปรับความเร็วการเดิน",
    Value = { Min = 16, Max = 200, Default = 16 },

    Callback = function(v)
        SpeedValue = v
        if SpeedEnabled then
            local player = game.Players.LocalPlayer
            if player.Character and player.Character:FindFirstChild("Humanoid") then
                player.Character.Humanoid.WalkSpeed = SpeedValue
            end
        end
    end
})

-- ✅ อัปเดตค่าความเร็ว + คืนค่าปกติ ตอนเกิดใหม่
game.Players.LocalPlayer.CharacterAdded:Connect(function(character)
    character:WaitForChild("Humanoid")
    task.wait(0.1) -- รอโหลดตัวสั้นลง
    if SpeedEnabled then
        character.Humanoid.WalkSpeed = SpeedValue
    else
        character.Humanoid.WalkSpeed = NormalSpeed -- คืนค่าปกติเมื่อเกิดใหม่
    end
end)

-- =========================
-- 🦘 ระบบกระโดด | มีปุ่มเปิด-ปิด + ปรับค่า
-- =========================
local JumpEnabled = false
local JumpPowerValue = 50 -- ค่าปกติของเกม
local NormalJump = 50

-- ปุ่มเปิด-ปิด กระโดด
MainSection:Toggle({
    Title = "เปิดใช้งานค่ากระโดด",
    Default = false,

    Callback = function(v)
        JumpEnabled = v
        local player = game.Players.LocalPlayer
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            -- ถ้าปิด คืนค่าปกติ 50
            player.Character.Humanoid.JumpPower = v and JumpPowerValue or NormalJump
        end
    end
})

-- แถบปรับค่าความสูงกระโดด
MainSection:Slider({
    Title = "ปรับความสูงกระโดด",
    Value = { Min = 50, Max = 300, Default = 50 }, -- 50=ปกติ, สูงถึง 300
    Callback = function(v)
        JumpPowerValue = v
        -- ถ้าเปิดอยู่ ค่าจะเปลี่ยนทันที
        if JumpEnabled then
            local player = game.Players.LocalPlayer
            if player.Character and player.Character:FindFirstChild("Humanoid") then
                player.Character.Humanoid.JumpPower = JumpPowerValue
            end
        end
    end
})

-- ✅ อัปเดตค่ากระโดดอัตโนมัติ ตอนเกิดใหม่
game.Players.LocalPlayer.CharacterAdded:Connect(function(character)
    character:WaitForChild("Humanoid")
    task.wait(0.2) -- รอโหลดตัว
    if JumpEnabled then
        character.Humanoid.JumpPower = JumpPowerValue
    else
        character.Humanoid.JumpPower = NormalJump
    end
end)

-- =========================
-- 📱 ระบบบินมือถือ
-- =========================

local FlyEnabled = false
local FlySpeed = 50

MainSection:Toggle({
    Title = "เปิดบิน",
    Default = false,

    Callback = function(v)

        FlyEnabled = v

        local player = game.Players.LocalPlayer
        local char = player.Character or player.CharacterAdded:Wait()
        local hrp = char:WaitForChild("HumanoidRootPart")
        local hum = char:WaitForChild("Humanoid")

        if v then

            local BV = Instance.new("BodyVelocity")
            BV.Name = "FlyForce"
            BV.MaxForce = Vector3.new(999999,999999,999999)
            BV.Parent = hrp

            local BG = Instance.new("BodyGyro")
            BG.Name = "FlyGyro"
            BG.MaxTorque = Vector3.new(999999,999999,999999)
            BG.Parent = hrp

            task.spawn(function()

                while FlyEnabled do
                    task.wait()

                    local cam = workspace.CurrentCamera
                    local move = hum.MoveDirection

                    BV.Velocity =
                        (cam.CFrame.LookVector * move.Z * FlySpeed) +
                        (cam.CFrame.RightVector * move.X * FlySpeed)

                    BG.CFrame = cam.CFrame

                end

                if hrp:FindFirstChild("FlyForce") then
                    hrp.FlyForce:Destroy()
                end

                if hrp:FindFirstChild("FlyGyro") then
                    hrp.FlyGyro:Destroy()
                end

            end)
        end
    end
})

MainSection:Slider({
    Title = "ความเร็วบิน",

    Value = {
        Min = 20,
        Max = 300,
        Default = 50
    },

    Callback = function(v)
        FlySpeed = v
    end
})

-- FOLLOW PLAYER VARIABLES
local FollowEnabled = false
local SelectedPlayer = nil

-- PLAYER LIST
local PlayerNames = {}
local function RefreshPlayerList()
    PlayerNames = {}
    for _, plr in pairs(game.Players:GetPlayers()) do
        if plr ~= game.Players.LocalPlayer then table.insert(PlayerNames, plr.Name) end
    end
end
RefreshPlayerList()

game.Players.PlayerAdded:Connect(RefreshPlayerList)
game.Players.PlayerRemoving:Connect(RefreshPlayerList)

-- SELECT PLAYER
MainSection:Dropdown({
    Title = "เลือกผู้เล่น",
    Values = PlayerNames,
    Multi = false,
    Default = nil,

    Callback = function(v) SelectedPlayer = v end
})

-- FOLLOW PLAYER
MainSection:Toggle({
    Title = "บินติดตามผู้เล่น",
    Default = false,

    Callback = function(v)
        FollowEnabled = v
        if v then
            task.spawn(function()
                while FollowEnabled do
                    task.wait()
                    local LocalPlayer = game.Players.LocalPlayer
                    local Target = game.Players:FindFirstChild(SelectedPlayer)
                    if Target and Target.Character and Target.Character:FindFirstChild("HumanoidRootPart") 
                    and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                        -- ✅ ปรับตำแหน่งลงมาใกล้พื้นขึ้น
                        LocalPlayer.Character.HumanoidRootPart.CFrame = Target.Character.HumanoidRootPart.CFrame * CFrame.new(0, -1, -3)
                    end
                end
            end)
        end
    end
})

-- ESP SYSTEM
local ESPEnabled = false

PlayerSection:Toggle({
    Title = "มองเห็นผู้เล่น (ESP)",
    Default = false,

    Callback = function(v)
        ESPEnabled = v
        for _, player in pairs(game.Players:GetPlayers()) do
            if player ~= game.Players.LocalPlayer and player.Character then
                if v then
                    if not player.Character:FindFirstChild("Highlight") then
                        local highlight = Instance.new("Highlight")
                        highlight.FillColor = Color3.fromRGB(255,0,0)
                        highlight.OutlineColor = Color3.fromRGB(255,255,255)
                        highlight.FillTransparency = 0.5
                        highlight.Parent = player.Character
                    end
                else
                    local h = player.Character:FindFirstChild("Highlight")
                    if h then h:Destroy() end
                end
            end
        end
    end
})

-- AUTO ADD ESP
game.Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(char)
        wait(1)
        if ESPEnabled then
            local highlight = Instance.new("Highlight")
            highlight.FillColor = Color3.fromRGB(255,0,0)
            highlight.OutlineColor = Color3.fromRGB(255,255,255)
            highlight.FillTransparency = 0.5
            highlight.Parent = char
        end
    end)
end)

-- LOW GRAPHICS
PlayerSection:Button({
    Title = "ลดกราฟิกให้เกมลื่น",
    Desc = "ปิดเอฟเฟกต์และแสงต่างๆ",

    Callback = function()
        game.Lighting.GlobalShadows = false
        game.Lighting.FogEnd = 100000
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        for _, v in pairs(game:GetDescendants()) do
            if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") or v:IsA("BloomEffect") or v:IsA("BlurEffect") then
                pcall(function() v:Destroy() end)
            end
        end
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") then
                pcall(function() v.Material = Enum.Material.SmoothPlastic v.Reflectance = 0 end)
            end
        end
    end
})

-- =========================
-- TELEPORT PLAYER SYSTEM ✅ แก้ไขแล้ว
-- =========================

local TpEnabled = false
local SelectedTpPlayer = nil
local TpPlayers = {}

local function RefreshTpList()
    TpPlayers = {}
    for _, plr in pairs(game.Players:GetPlayers()) do
        if plr ~= game.Players.LocalPlayer then table.insert(TpPlayers, plr.Name) end
    end
end
RefreshTpList()

game.Players.PlayerAdded:Connect(RefreshTpList)
game.Players.PlayerRemoving:Connect(RefreshTpList)

MainSection:Dropdown({
    Title = "เลือกคนที่ต้องการวาร์ปหา",
    Values = TpPlayers,
    Multi = false,
    Default = nil,

    Callback = function(v) SelectedTpPlayer = v end
})

MainSection:Button({
    Title = "วาร์ปไปหา (ครั้งเดียว)",
    Desc = "ย้ายตัวไปหาผู้เล่นที่เลือกไว้ ตำแหน่งลงมาต่ำกว่าเดิม",

    Callback = function()
        local LocalPlayer = game.Players.LocalPlayer
        local Target = game.Players:FindFirstChild(SelectedTpPlayer)
        if Target and Target.Character and Target.Character:FindFirstChild("HumanoidRootPart") 
        and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            -- ✅ เปลี่ยน Y จาก 3 เป็น -1 เพื่อลงมาติดพื้น ไม่ลอยสูง
            LocalPlayer.Character.HumanoidRootPart.CFrame = Target.Character.HumanoidRootPart.CFrame * CFrame.new(0, -1, 2)
        end
    end
})

MainSection:Toggle({
    Title = "วาร์ปตามอัตโนมัติ",
    Default = false,

    Callback = function(v)
        TpEnabled = v
        if v then
            task.spawn(function()
                while TpEnabled do
                    task.wait(0.1) -- ลดความกระตุกลงเล็กน้อย
                    local LocalPlayer = game.Players.LocalPlayer
                    local Target = game.Players:FindFirstChild(SelectedTpPlayer)
                    if Target and Target.Character and Target.Character:FindFirstChild("HumanoidRootPart") 
                    and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                        -- ✅ ปรับตำแหน่งลงมาใกล้พื้น ไม่ลอยเหนือหัว
                        LocalPlayer.Character.HumanoidRootPart.CFrame = Target.Character.HumanoidRootPart.CFrame * CFrame.new(0, -1, 2)
                    end
                end
            end)
        end
    end
})

-- =========================
-- 🔫 ระบบยิงมีวงแดง | ปลอดภัยที่สุด ไม่เด้งแน่นอน
-- =========================

local RedCircleAim = false
local CirclePart = nil
local CurrentTarget = nil

-- สร้างวงแดงรอบเป้าหมาย
local function CreateRedCircle(center)
    if CirclePart then CirclePart:Destroy() end
    CirclePart = Instance.new("Part")
    CirclePart.Name = "RedCircle"
    CirclePart.Shape = Enum.PartType.Cylinder
    CirclePart.Material = Enum.Material.Neon
    CirclePart.BrickColor = BrickColor.new("Bright red")
    CirclePart.Transparency = 0.3
    CirclePart.Size = Vector3.new(4, 0.2, 4)
    CirclePart.Anchored = true
    CirclePart.CanCollide = false
    CirclePart.CFrame = CFrame.new(center.Position) * CFrame.Angles(math.rad(90), 0, 0)
    CirclePart.Parent = workspace
end

-- หาคนที่ใกล้ที่สุด
local function GetClosest()
    local lplr = game.Players.LocalPlayer
    if not lplr.Character or not lplr.Character:FindFirstChild("HumanoidRootPart") then 
        if CirclePart then CirclePart:Destroy() end
        CurrentTarget = nil
        return nil 
    end
    local pos = lplr.Character.HumanoidRootPart.Position
    local dist, plr = math.huge, nil

    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= lplr and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            local d = (pos - v.Character.HumanoidRootPart.Position).Magnitude
            if d < 250 and d < dist then 
                dist, plr = d, v
                CurrentTarget = v
                CreateRedCircle(v.Character.HumanoidRootPart)
            end
        end
    end

    if not plr then 
        CurrentTarget = nil
        if CirclePart then CirclePart:Destroy() end
    end
    return plr
end

-- ✅ วิธีปลอดภัยที่สุด: บังคับกล้องเล็งเป้าหมายแทน
MainSection:Toggle({
    Title = "เปิดยิงมีวงแดง (ปลอดภัยสุดๆ)",
    Default = false,

    Callback = function(v)
        RedCircleAim = v
        if not RedCircleAim then 
            if CirclePart then CirclePart:Destroy() end
            CurrentTarget = nil
            return 
        end

        -- ใช้วิธีบังคับกล้องหันไปหาเป้าหมาย **ไม่แตะโค้ดเกมเลย**
        task.spawn(function()
            while RedCircleAim do
                task.wait(0.01)
                GetClosest()

                if CurrentTarget and CurrentTarget.Character and CurrentTarget.Character:FindFirstChild("Head") then
                    -- หันกล้องไปหัวเป้าหมายตลอดเวลา
                    local cam = workspace.CurrentCamera
                    cam.CFrame = CFrame.new(cam.CFrame.Position, CurrentTarget.Character.Head.Position)
                end
            end
        end)
    end
})

-- =========================
-- UI THEME SYSTEM
-- =========================

local ThemeColors = {
    Black = Color3.fromRGB(25,25,25),
    White = Color3.fromRGB(255,255,255),
    Pink = Color3.fromRGB(255,105,180),
    Red = Color3.fromRGB(255,0,0),
    Blue = Color3.fromRGB(0,120,255)
}

PlayerSection:Dropdown({
    Title = "เปลี่ยนสีธีมเมนู",
    Values = {"ดำ","ขาว","ชมพู","แดง","น้ำเงิน"},
    Multi = false,
    Default = "ดำ",

    Callback = function(v)
        pcall(function() Window:SetAccentColor(ThemeColors[v]) end)
    end
})
