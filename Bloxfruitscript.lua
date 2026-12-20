
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

-- kill old instances if re-executed
pcall(function()
    if _G.BFCustom and _G.BFCustom.Gui then
        _G.BFCustom.Gui:Destroy()
    end
    if _G.BFCustom and _G.BFCustom.Connections then
        for _, c in pairs(_G.BFCustom.Connections) do
            pcall(function() c:Disconnect() end)
        end
    end
end)

_G.BFCustom = { Connections = {}, State = {} }
local S = _G.BFCustom.State
S.InfJump = false
S.Fly = false
S.FlySpeed = 80
S.ESP = false
S.AutoFarm = false
S.NoCooldown = false
S.WalkSpeed = 16
S.JumpPower = 50
S.FlyDir = Vector3.zero

local function addConn(conn)
    table.insert(_G.BFCustom.Connections, conn)
    return conn
end

local function getChar()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

local function getHRP()
    local char = getChar()
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function getHum()
    local char = getChar()
    return char and char:FindFirstChildOfClass("Humanoid")
end

local function notify(title, text)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = title,
            Text = text,
            Duration = 3
        })
    end)
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BFCustomGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
_G.BFCustom.Gui = ScreenGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 260, 0, 380)
Main.Position = UDim2.new(0, 20, 0, 80)
Main.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
Main.BackgroundTransparency = 0.05
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 10)
Corner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(90, 200, 255)
Stroke.Thickness = 1.5
Stroke.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -50, 0, 34)
Title.Position = UDim2.new(0, 10, 0, 4)
Title.BackgroundTransparency = 1
Title.Text = "BLOX FRUITS // Neverf42k"
Title.TextColor3 = Color3.fromRGB(90, 200, 255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Main

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 34, 0, 34)
CloseBtn.Position = UDim2.new(1, -40, 0, 4)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.new(1, 1, 1)
CloseBtn.TextScaled = true
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = Main
local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseBtn
addConn(CloseBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
end))

local Reopen = Instance.new("TextButton")
Reopen.Size = UDim2.new(0, 50, 0, 50)
Reopen.Position = UDim2.new(0, 20, 0, 40)
Reopen.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
Reopen.Text = "BF"
Reopen.TextColor3 = Color3.fromRGB(90, 200, 255)
Reopen.TextScaled = true
Reopen.Font = Enum.Font.GothamBold
Reopen.BorderSizePixel = 0
Reopen.Visible = false
Reopen.Parent = ScreenGui
local ReopenCorner = Instance.new("UICorner")
ReopenCorner.CornerRadius = UDim.new(1, 0)
ReopenCorner.Parent = Reopen
addConn(Reopen.MouseButton1Click:Connect(function()
    Main.Visible = true
    Reopen.Visible = false
end))
addConn(CloseBtn.MouseButton1Click:Connect(function()
    Reopen.Visible = true
end))

local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, -20, 1, -50)
Scroll.Position = UDim2.new(0, 10, 0, 44)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 4
Scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
Scroll.Parent = Main

local List = Instance.new("UIListLayout")
List.Padding = UDim.new(0, 6)
List.SortOrder = Enum.SortOrder.LayoutOrder
List.Parent = Scroll

-- toggle button factory
local function makeToggle(text, key, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 40)
    Btn.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
    Btn.Text = text .. "  [OFF]"
    Btn.TextColor3 = Color3.fromRGB(220, 220, 220)
    Btn.TextScaled = true
    Btn.Font = Enum.Font.Gotham
    Btn.BorderSizePixel = 0
    Btn.Parent = Scroll
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = Btn
    addConn(Btn.MouseButton1Click:Connect(function()
        S[key] = not S[key]
        Btn.Text = text .. (S[key] and "  [ON]" or "  [OFF]")
        Btn.BackgroundColor3 = S[key] and Color3.fromRGB(40, 120, 80) or Color3.fromRGB(30, 30, 36)
        if callback then callback(S[key]) end
    end))
    return Btn
end

local function makeButton(text, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 40)
    Btn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    Btn.Text = text
    Btn.TextColor3 = Color3.fromRGB(220, 220, 220)
    Btn.TextScaled = true
    Btn.Font = Enum.Font.Gotham
    Btn.BorderSizePixel = 0
    Btn.Parent = Scroll
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = Btn
    addConn(Btn.MouseButton1Click:Connect(callback))
    return Btn
end

local function makeSlider(text, key, min, max, default, callback)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 0, 55)
    Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
    Frame.BorderSizePixel = 0
    Frame.Parent = Scroll
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = Frame

    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(1, -10, 0, 20)
    Lbl.Position = UDim2.new(0, 5, 0, 2)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = text .. ": " .. tostring(default)
    Lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
    Lbl.TextScaled = true
    Lbl.Font = Enum.Font.Gotham
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.Parent = Frame

    local Bar = Instance.new("Frame")
    Bar.Size = UDim2.new(1, -10, 0, 8)
    Bar.Position = UDim2.new(0, 5, 0, 40)
    Bar.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    Bar.BorderSizePixel = 0
    Bar.Parent = Frame
    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(1, 0)
    bc.Parent = Bar

    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    Fill.BackgroundColor3 = Color3.fromRGB(90, 200, 255)
    Fill.BorderSizePixel = 0
    Fill.Parent = Bar
    local fc = Instance.new("UICorner")
    fc.CornerRadius = UDim.new(1, 0)
    fc.Parent = Fill

    local dragging = false
    local function update(input)
        local rel = math.clamp((input.Position.X - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X, 0, 1)
        local val = math.floor(min + (max - min) * rel)
        S[key] = val
        Fill.Size = UDim2.new(rel, 0, 1, 0)
        Lbl.Text = text .. ": " .. tostring(val)
        if callback then callback(val) end
    end
    addConn(Bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            update(input)
        end
    end))
    addConn(UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input)
        end
    end))
    addConn(UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end))
    return Frame
end


local function applyJumpPower()
    local hum = getHum()
    if hum then
        hum.UseJumpPower = true
        hum.JumpPower = S.JumpPower
    end
end

addConn(RunService.Stepped:Connect(function()
    if not S.InfJump then return end
    local char = LocalPlayer.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    -- force jump state every frame while in air
    if hum:GetState() == Enum.HumanoidStateType.Freefall or hum:GetState() == Enum.HumanoidStateType.Jumping then
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end))

-- also hook CharacterAdded so JumpPower persists
addConn(LocalPlayer.CharacterAdded:Connect(function()
    task.wait(1)
    applyJumpPower()
end))


local flyBodyVelocity = nil
local flyBodyGyro = nil

local function startFly()
    local hrp = getHRP()
    if not hrp then return end
    local hum = getHum()
    if hum then hum.PlatformStand = true end
    if flyBodyVelocity then flyBodyVelocity:Destroy() end
    if flyBodyGyro then flyBodyGyro:Destroy() end
    flyBodyVelocity = Instance.new("BodyVelocity")
    flyBodyVelocity.MaxForce = Vector3.new(1e6, 1e6, 1e6)
    flyBodyVelocity.Velocity = Vector3.zero
    flyBodyVelocity.Parent = hrp
    flyBodyGyro = Instance.new("BodyGyro")
    flyBodyGyro.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
    flyBodyGyro.P = 1e4
    flyBodyGyro.CFrame = hrp.CFrame
    flyBodyGyro.Parent = hrp
end

local function stopFly()
    local hrp = getHRP()
    local hum = getHum()
    if hum then hum.PlatformStand = false end
    if flyBodyVelocity then flyBodyVelocity:Destroy(); flyBodyVelocity = nil end
    if flyBodyGyro then flyBodyGyro:Destroy(); flyBodyGyro = nil end
    if hrp then
        hrp.Velocity = Vector3.zero
    end
end

-- fly direction: camera look vector; vertical via jump/crouch keys (mobile: jump button / shiftlock)
addConn(RunService.RenderStepped:Connect(function()
    if not S.Fly then return end
    local hrp = getHRP()
    local hum = getHum()
    if not hrp or not hum then return end
    local cam = Camera
    if not cam then return end

    -- forward/back/left/right from Humanoid.MoveDirection (mobile joystick feeds this)
    local moveDir = hum.MoveDirection
    -- but MoveDirection is world-space from joystick relative to camera, use as is
    local velocity = moveDir * S.FlySpeed

    -- vertical: jump button = up, crouch/shift = down
    local upDown = 0
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then upDown = 1 end
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then upDown = -1 end
    -- mobile: detect touch on jump button is not directly exposed; use camera pitch
    if upDown == 0 then
        -- optional: auto-follow camera pitch
        local look = cam.CFrame.LookVector
        velocity = velocity + Vector3.new(0, look.Y * S.FlySpeed, 0)
    else
        velocity = velocity + Vector3.new(0, upDown * S.FlySpeed, 0)
    end

    if flyBodyVelocity then
        flyBodyVelocity.Velocity = velocity
    end
    if flyBodyGyro then
        flyBodyGyro.CFrame = CFrame.new(hrp.Position, hrp.Position + cam.CFrame.LookVector)
    end
end))

-- toggle fly
local function setFly(state)
    S.Fly = state
    if state then startFly() else stopFly() end
end


local espFolder = Instance.new("Folder")
espFolder.Name = "BFCustomESP"
espFolder.Parent = ScreenGui

local function createESP(adornee, color, text)
    if not adornee then return end
    local billboard = Instance.new("BillboardGui")
    billboard.Adornee = adornee
    billboard.Size = UDim2.new(0, 120, 0, 30)
    billboard.AlwaysOnTop = true
    billboard.Parent = espFolder

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = color
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = billboard
    return billboard
end

local function clearESP()
    for _, c in ipairs(espFolder:GetChildren()) do
        c:Destroy()
    end
end

local function refreshESP()
    clearESP()
    if not S.ESP then return end
    -- fruits & chests: scan workspace for Tool/Model with Fruit name pattern
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Tool") and obj.Name:lower():find("fruit") then
            createESP(obj.Handle or obj, Color3.fromRGB(255, 200, 0), obj.Name)
        elseif obj:IsA("Model") and obj.Name:lower():find("chest") then
            local part = obj:FindFirstChildWhichIsA("BasePart")
            if part then createESP(part, Color3.fromRGB(0, 255, 150), "CHEST") end
        end
    end
    -- players
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            if head then createESP(head, Color3.fromRGB(255, 80, 80), plr.Name) end
        end
    end
end

-- refresh ESP periodically while active
task.spawn(function()
    while true do
        task.wait(2)
        if S.ESP then pcall(refreshESP) end
    end
end)

addConn(RunService.Stepped:Connect(function()
    if not S.NoCooldown then return end
    local char = LocalPlayer.Character
    if not char then return end
    for _, obj in ipairs(char:GetChildren()) do
        if obj:IsA("NumberValue") or obj:IsA("IntValue") then
            if obj.Name:lower():find("cooldown") or obj.Name:lower():find("cd") then
                obj.Value = 0
            end
        end
    end
    if LocalPlayer:FindFirstChild("CoolDowns") then
        for _, obj in ipairs(LocalPlayer.CoolDowns:GetChildren()) do
            if obj:IsA("NumberValue") or obj:IsA("IntValue") then
                obj.Value = 0
            end
        end
    end
  end)
  
local function findNearestEnemy()
    local hrp = getHRP()
    if not hrp then return nil end
    local nearest, dist = nil, math.huge
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") then
            local hum = obj:FindFirstChildOfClass("Humanoid")
            local root = obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChildWhichIsA("BasePart")
            if root and hum and hum.Health > 0 and obj ~= LocalPlayer.Character then
                local d = (root.Position - hrp.Position).Magnitude
                if d < dist and d < 300 then
                    nearest, dist = obj, d
                end
            end
        end
    end
    return nearest
end

task.spawn(function()
    while true do
        task.wait(0.3)
        if S.AutoFarm then
            local enemy = findNearestEnemy()
            local hrp = getHRP()
            if enemy and hrp then
                local root = enemy:FindFirstChild("HumanoidRootPart") or enemy:FindFirstChildWhichIsA("BasePart")
                if root then
                    -- tween to enemy (fast)
                    local tween = TweenService:Create(hrp, TweenInfo.new(0.15, Enum.EasingStyle.Linear), {CFrame = root.CFrame * CFrame.new(0, 0, 3)})
                    tween:Play()
                    -- simulate attack: fire click / tool activation
                    local char = LocalPlayer.Character
                    if char then
                        local tool = char:FindFirstChildOfClass("Tool")
                        if tool then
                            pcall(function() tool:Activate() end)
                        end
                    end
                end
            end
        end
    end
end)


local function teleportTo(pos)
    local hrp = getHRP()
    if hrp then
        hrp.CFrame = CFrame.new(pos)
    end
end

makeToggle("Infinite Jump", "InfJump", function(state)
    if state then applyJumpPower() end
end)

makeToggle("Fly", "Fly", function(state)
    setFly(state)
end)

makeSlider("Fly Speed", "FlySpeed", 20, 300, 80, function(v)
    S.FlySpeed = v
end)

makeSlider("Walk Speed", "WalkSpeed", 16, 300, 16, function(v)
    local hum = getHum()
    if hum then hum.WalkSpeed = v end
end)

makeSlider("Jump Power", "JumpPower", 50, 500, 50, function(v)
    S.JumpPower = v
    applyJumpPower()
end)

makeToggle("ESP (Fruits/Chests/Players)", "ESP", function(state)
    if state then refreshESP() else clearESP() end
end)

makeToggle("No Cooldown (skills/geppo)", "NoCooldown")

makeToggle("Auto Farm (nearest enemy)", "AutoFarm")

makeButton("Teleport to Sea 1 (Starter)", function()
    teleportTo(Vector3.new(1000, 100, 1000))
end)
makeButton("Teleport to Sea 2 (Fishman)", function()
    teleportTo(Vector3.new(-2000, 100, -2000))
end)
makeButton("Teleport to Sea 3 (Dressrosa)", function()
    teleportTo(Vector3.new(3000, 100, 3000))
end)

makeButton("Noclip ON/OFF", function()
    S.Noclip = not S.Noclip
    local char = LocalPlayer.Character
    if char then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = not S.Noclip
            end
        end
    end
end)

makeButton("Reset Character", function()
    local hum = getHum()
    if hum then hum.Health = 0 end
end)

applyJumpPower()
notify("BFCustom", "Loaded. Infinite Jump + Fly ready.")
print("[BFCustom] loaded, N phantomcode433 build")
