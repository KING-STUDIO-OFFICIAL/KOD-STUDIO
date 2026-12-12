warn("KOD HUB: iniciando")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local StatsService = game:GetService("Stats")
local TeleportService = game:GetService("TeleportService")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local KodUI
do
    local ok, res = pcall(function()
        local fn = loadstring(game:HttpGet("https://raw.githubusercontent.com/KING-STUDIO-OFFICIAL/KOD-STUDIO/refs/heads/main/KodUI.lua"))
        if type(fn) ~= "function" then error("bad chunk") end
        return fn()
    end)
    if not ok then warn("KOD HUB: error KodUI: " .. tostring(res)) end
    if ok and type(res) == "table" then KodUI = res end
end
if not KodUI then
    warn("KOD HUB: no se pudo cargar KodUI")
    return
end

local __ok, __err = xpcall(function()
local S = {
    Silent = false,
    Wallbang = false,
    WallbangMode = "Bullet TP",
    WallbangTransp = 0.05,
    SilentHitChance = 100,
    HitPart = "Head",
    WallCheck = false,
    TeamCheck = true,
    AliveCheck = true,
    MaxDistance = 2000,
    Prediction = 0,
    Priority = "Closest To Crosshair",
    ESPTargetHighlight = true,
    ESPTargetColor = Color3.fromRGB(255, 220, 0),
    Aimbot = false,
    AimSmooth = 30,
    AimHold = false,
    AimSticky = false,
    TargetLine = false,
    FOVRadius = 200,
    FOVMode = UserInputService.TouchEnabled and "Mobile" or "PC",
    FOVShow = true,
    FOVStyle = "Circle",
    FOVFilled = false,
    FOVThickness = 2,
    FOVTransparency = 1,
    FOVSpin = false,
    FOVAnim = 1,
    FOVSpinSpeed = 2,
    FOVGlow = false,
    FOVLabel = false,
    FOVOffsetX = 0,
    FOVOffsetY = 0,
    FOVGradient = false,
    FOVColor2 = Color3.fromRGB(180, 60, 255),
    FOVColor = Color3.fromRGB(0, 255, 230),
    FOVRainbow = false,
    FOVLockColor = true,
    FOVLockedColor = Color3.fromRGB(255, 40, 70),
    TargetHUD = true,
    HUDDetached = false,
    HUDScale = 1,
    HUDLocked = false,
    HUDRainbow = false,
    HUDColor = Color3.fromRGB(0, 255, 230),
    HUDMarkColor = Color3.fromRGB(255, 30, 30),
    HUDCustomImage = false,
    ESP = false,
    ESPTeamCheck = true,
    ESPMaxDist = 1500,
    ESPTextSize = 14,
    Box = false,
    BoxStyle = "Corner",
    BoxGlow = false,
    BoxThick = 1.5,
    BoxOutline = false,
    BoxFillOpacity = 0.22,
    CornerLen = 0.25,
    NameBg = false,
    NameStyle = "Display Name",
    ESPFont = 2,
    ESPFade = false,
    ESPFOVDim = false,
    VisText = false,
    VelText = false,
    Flags = false,
    TrackerTarget = "Feet",
    PredDot = false,
    RadarCone = false,
    RadarRotate = true,
    Skeleton = false,
    SkelThick = 1.5,
    HeadDot = false,
    LookLine = false,
    LookLength = 8,
    Health = false,
    HealthSide = "Left",
    HealthText = false,
    Name = false,
    Distance = false,
    Weapon = false,
    TeamName = false,
    Tracker = false,
    TrackerOrigin = "Bottom",
    Arrows = false,
    ArrowRadius = 180,
    ArrowSize = 14,
    Chams = false,
    ChamsFill = 0.5,
    ChamsFillColor = Color3.fromRGB(255, 40, 70),
    ChamsOutlineColor = Color3.fromRGB(255, 255, 255),
    ChamsThrough = true,
    ChamsPulse = false,
    ESPColor = Color3.fromRGB(255, 40, 70),
    ESPVisibleColor = Color3.fromRGB(60, 255, 90),
    ESPVisCheck = false,
    ESPTeamColor = false,
    ESPRainbow = false,
    Radar = false,
    RadarSize = 80,
    RadarRange = 200,
    RadarX = 110,
    RadarY = 220,
    RadarColor = Color3.fromRGB(0, 255, 230),
    CH = false,
    CHStyle = "Cross",
    CHSize = 10,
    CHGap = 4,
    CHThick = 1.5,
    CHSpin = false,
    CHDot = true,
    CHRainbow = false,
    CHColor = Color3.fromRGB(0, 255, 230),
    Speed = false,
    SpeedValue = 20,
    CFSpeed = false,
    CFSpeedValue = 40,
    JumpOn = false,
    JumpValue = 70,
    Bhop = false,
    InfJump = false,
    NoClip = false,
    Fly = false,
    FlySpeed = 60,
    GravityOn = false,
    GravityValue = 196,
    CamFOVOn = false,
    CamFOV = 90,
    Spin = false,
    SpinSpeed = 30,
    Hitbox = false,
    HitboxSize = 5,
    TimeOn = false,
    TimeValue = 14,
    SelPlayer = nil,
    AntiAFK = false
}

local connections = {}
local function bind(signal, fn)
    local c = signal:Connect(fn)
    table.insert(connections, c)
    return c
end

local hasDrawing = false
pcall(function() hasDrawing = Drawing and Drawing.new and true or false end)

local cast
pcall(function() cast = require(game.ReplicatedStorage:WaitForChild("SimpleCast", 5)) end)

local function newDraw(kind)
    local ok, obj = pcall(Drawing.new, kind)
    if ok then return obj end
end

local function rainbow(speed)
    return Color3.fromHSV((tick() * (speed or 0.2)) % 1, 1, 1)
end

local function guiParent()
    local ok, gui = pcall(function() return gethui and gethui() end)
    if ok and gui then return gui end
    local ok2 = pcall(function() return CoreGui.Name end)
    if ok2 then return CoreGui end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local FOVCircle, FOVCircle2, FOVGlowC, FOVLabelTxt, PredDotObj, RadarCone1, RadarCone2
local FOVPoly = {}
local FOVDots = {}
local CHLines = {}
local CHCircle, CHDotObj
local RadarBg, RadarRing, RadarRing2, RadarH, RadarV, RadarSweep, RadarCenter
local TargetLineObj

if hasDrawing then
    FOVGlowC = newDraw("Circle")
    FOVCircle = newDraw("Circle")
    FOVCircle2 = newDraw("Circle")
    FOVLabelTxt = newDraw("Text")
    PredDotObj = newDraw("Circle")
    RadarCone1 = newDraw("Line")
    RadarCone2 = newDraw("Line")
    for i = 1, 128 do
        local l = newDraw("Line")
        if l then l.Visible = false l.Transparency = 1 table.insert(FOVPoly, l) end
    end
    for i = 1, 6 do
        local d = newDraw("Circle")
        if d then d.Visible = false d.Filled = true d.NumSides = 16 table.insert(FOVDots, d) end
    end
    for i = 1, 4 do
        local l = newDraw("Line")
        if l then l.Visible = false table.insert(CHLines, l) end
    end
    CHCircle = newDraw("Circle")
    CHDotObj = newDraw("Circle")
    RadarBg = newDraw("Circle")
    RadarRing = newDraw("Circle")
    RadarRing2 = newDraw("Circle")
    RadarH = newDraw("Line")
    RadarV = newDraw("Line")
    RadarSweep = newDraw("Line")
    RadarCenter = newDraw("Circle")
    TargetLineObj = newDraw("Line")
end

local function GetCenter()
    local base
    if S.FOVMode == "PC" then
        base = UserInputService:GetMouseLocation()
    else
        base = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    end
    return base + Vector2.new(S.FOVOffsetX, S.FOVOffsetY)
end

local function IsAlive(char)
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    return hum and hum.Health > 0
end

local function IsEnemy(plr, check)
    if not check then return true end
    if plr.Team and LocalPlayer.Team and plr.Team == LocalPlayer.Team then return false end
    return true
end

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.IgnoreWater = true

local function IsVisible(part, char)
    local origin = Camera.CFrame.Position
    local filter = {Camera}
    if LocalPlayer.Character then table.insert(filter, LocalPlayer.Character) end
    rayParams.FilterDescendantsInstances = filter
    local result = Workspace:Raycast(origin, part.Position - origin, rayParams)
    if not result then return true end
    return result.Instance:IsDescendantOf(char)
end

local PartNames = {"Head", "UpperTorso", "HumanoidRootPart", "LowerTorso", "Torso", "LeftUpperArm", "RightUpperArm", "LeftUpperLeg", "RightUpperLeg"}

local function GetAimPart(char, center)
    local mode = S.HitPart
    if mode == "Head" then
        return char:FindFirstChild("Head")
    elseif mode == "Torso" then
        return char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("HumanoidRootPart")
    elseif mode == "HumanoidRootPart" then
        return char:FindFirstChild("HumanoidRootPart")
    elseif mode == "LowerTorso" then
        return char:FindFirstChild("LowerTorso") or char:FindFirstChild("HumanoidRootPart")
    elseif mode == "Random" then
        local list = {}
        for _, n in ipairs(PartNames) do
            local p = char:FindFirstChild(n)
            if p then table.insert(list, p) end
        end
        return list[math.random(1, #list)]
    elseif mode == "Closest Part" then
        local best, bestDist = nil, math.huge
        for _, n in ipairs(PartNames) do
            local p = char:FindFirstChild(n)
            if p then
                local sp, on = Camera:WorldToViewportPoint(p.Position)
                if on then
                    local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                    if d < bestDist then best, bestDist = p, d end
                end
            end
        end
        return best or char:FindFirstChild("HumanoidRootPart")
    end
    return char:FindFirstChild("Head")
end

local CurrentTarget, CurrentPart
local StickyTarget

local function GetTarget()
    local myChar = LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot then return nil, nil end
    local center = GetCenter()
    if S.AimSticky and StickyTarget and StickyTarget.Character and IsAlive(StickyTarget.Character) then
        local part = GetAimPart(StickyTarget.Character, center)
        if part and (not S.WallCheck or IsVisible(part, StickyTarget.Character)) then
            return StickyTarget, part
        end
    end
    local bestPlr, bestPart, shortest = nil, nil, math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and IsEnemy(plr, S.TeamCheck) then
            local char = plr.Character
            local root = char:FindFirstChild("HumanoidRootPart")
            if root and ((not S.AliveCheck) or IsAlive(char)) then
                if (root.Position - myRoot.Position).Magnitude <= S.MaxDistance then
                    local part = GetAimPart(char, center)
                    if part then
                        local sp, on = Camera:WorldToViewportPoint(part.Position)
                        if on then
                            local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                            if d <= S.FOVRadius then
                                local score = d
                                if S.Priority == "Closest Distance" then
                                    score = (root.Position - myRoot.Position).Magnitude
                                elseif S.Priority == "Lowest Health" then
                                    local h = char:FindFirstChildOfClass("Humanoid")
                                    score = h and h.Health or d
                                end
                                if score < shortest and ((not S.WallCheck) or IsVisible(part, char)) then
                                    shortest, bestPlr, bestPart = score, plr, part
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    StickyTarget = bestPlr
    return bestPlr, bestPart
end

local function PredPos(part)
    if S.Prediction > 0 and part.Parent then
        local r = part.Parent:FindFirstChild("HumanoidRootPart")
        if r then return part.Position + r.AssemblyLinearVelocity * S.Prediction end
    end
    return part.Position
end

local function WBChars()
    local chars = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then chars[#chars + 1] = plr.Character end
    end
    return chars
end

local function WBData(data)
    if type(data) ~= "table" then return data end
    local nd = {}
    for k, v in pairs(data) do nd[k] = v end
    local mt = getmetatable(data)
    if mt then setmetatable(nd, mt) end
    if S.WallbangMode == "All Walls" then
        local np = RaycastParams.new()
        np.FilterType = Enum.RaycastFilterType.Include
        np.FilterDescendantsInstances = WBChars()
        np.RespectCanCollide = false
        nd.RaycastParams = np
    end
    nd.PierceCount = math.max(nd.PierceCount or 0, 60)
    return nd
end

if cast and cast.Fire then
    local origFire = cast.Fire
    cast.Fire = function(self, origin, direction, speed, data)
        if S.Wallbang then data = WBData(data) end
        if S.Silent and CurrentTarget and CurrentPart and CurrentPart.Parent and math.random(1, 100) <= S.SilentHitChance then
            local v = PredPos(CurrentPart) - origin
            if v.Magnitude > 0.001 then direction = v.Unit end
        end
        if S.Wallbang and S.WallbangMode == "Bullet TP" and CurrentTarget and CurrentPart and CurrentPart.Parent then
            local tp = PredPos(CurrentPart)
            local back = origin - tp
            if back.Magnitude > 4 then
                origin = tp + back.Unit * 3
                direction = -back.Unit
            end
        end
        return origFire(self, origin, direction, speed, data)
    end
end

local origGravity = Workspace.Gravity
local origCamFOV = Camera.FieldOfView
local LightOrig = {
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    FogEnd = Lighting.FogEnd,
    GlobalShadows = Lighting.GlobalShadows,
    Ambient = Lighting.Ambient
}
local fpsValue = 60
local spectating = false

bind(UserInputService.JumpRequest, function()
    if S.InfJump then
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

bind(RunService.Stepped, function()
    if (S.NoClip or S.Fly) and LocalPlayer.Character then
        for _, v in ipairs(LocalPlayer.Character:GetDescendants()) do
            if v:IsA("BasePart") and v.CanCollide then v.CanCollide = false end
        end
    end
end)

bind(LocalPlayer.Idled, function()
    if S.AntiAFK then
        pcall(function()
            local vu = game:GetService("VirtualUser")
            vu:CaptureController()
            vu:ClickButton2(Vector2.new())
        end)
    end
end)

local function FlatLook()
    local look = Camera.CFrame.LookVector
    local flat = Vector3.new(look.X, 0, look.Z)
    if flat.Magnitude < 0.01 then flat = Vector3.new(0, 0, -1) end
    return flat.Unit
end

bind(RunService.Heartbeat, function(dt)
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not (hum and hrp) then return end

    if S.Speed then hum.WalkSpeed = S.SpeedValue end
    if S.JumpOn then
        hum.UseJumpPower = true
        hum.JumpPower = S.JumpValue
    end
    if S.CFSpeed and not S.Fly and hum.MoveDirection.Magnitude > 0 then
        hrp.CFrame = hrp.CFrame + hum.MoveDirection * (S.CFSpeedValue * dt)
    end
    if S.Bhop and hum.MoveDirection.Magnitude > 0 and hum.FloorMaterial ~= Enum.Material.Air then
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
    end
    if S.Spin then
        hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(S.SpinSpeed), 0)
    end
    if S.GravityOn then Workspace.Gravity = S.GravityValue end
    if S.CamFOVOn then Camera.FieldOfView = S.CamFOV end
    if S.TimeOn then Lighting.ClockTime = S.TimeValue end
    if S.Fly then
        local md = hum.MoveDirection
        local flat = FlatLook()
        local right = flat:Cross(Vector3.yAxis)
        local z = md:Dot(flat)
        local x = md:Dot(right)
        local look = Camera.CFrame.LookVector
        local vel = (look * z + Camera.CFrame.RightVector * x) * S.FlySpeed
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) or hum.Jump then
            vel = vel + Vector3.new(0, S.FlySpeed, 0)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
            vel = vel - Vector3.new(0, S.FlySpeed, 0)
        end
        hrp.AssemblyLinearVelocity = vel
    end
end)

local r15Bones = {{"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"}, {"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"}, {"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}}
local r6Bones = {{"Head", "Torso"}, {"Torso", "Left Arm"}, {"Torso", "Right Arm"}, {"Torso", "Left Leg"}, {"Torso", "Right Leg"}}
local boxEdges = {{0, 1}, {2, 3}, {4, 5}, {6, 7}, {0, 2}, {1, 3}, {4, 6}, {5, 7}, {0, 4}, {1, 5}, {2, 6}, {3, 7}}

local espCache = {}
local chamsCache = {}
local originalHitbox = {}
local singles = {"Square", "Fill", "Glow", "HealthBg", "HealthBar", "Tracker", "Dot", "NameTxt", "DistTxt", "WeaponTxt", "HpTxt", "TeamTxt", "Look", "Arrow", "RadarDot", "Outline", "NameBg", "VisTxt", "VelTxt"}
local arrays = {"Skeleton", "Corner", "Box3D", "Flags"}

local function CreateESP(plr)
    if plr == LocalPlayer or espCache[plr] or not hasDrawing then return end
    local c = {Skeleton = {}, Corner = {}, Box3D = {}, Flags = {}}
    for i = 1, 15 do local l = newDraw("Line") l.Visible = false table.insert(c.Skeleton, l) end
    for i = 1, 8 do local l = newDraw("Line") l.Visible = false table.insert(c.Corner, l) end
    for i = 1, 12 do local l = newDraw("Line") l.Visible = false table.insert(c.Box3D, l) end
    c.Outline = newDraw("Square") c.Outline.Filled = false c.Outline.Color = Color3.new(0, 0, 0) c.Outline.Visible = false
    c.NameBg = newDraw("Square") c.NameBg.Filled = true c.NameBg.Color = Color3.new(0, 0, 0) c.NameBg.Transparency = 0.5 c.NameBg.Visible = false
    c.Square = newDraw("Square") c.Square.Filled = false c.Square.Visible = false
    c.Fill = newDraw("Square") c.Fill.Filled = true c.Fill.Transparency = 0.22 c.Fill.Visible = false
    c.Glow = newDraw("Square") c.Glow.Filled = false c.Glow.Thickness = 5 c.Glow.Transparency = 0.3 c.Glow.Visible = false
    c.HealthBg = newDraw("Line") c.HealthBg.Thickness = 4 c.HealthBg.Color = Color3.new(0, 0, 0) c.HealthBg.Visible = false
    c.HealthBar = newDraw("Line") c.HealthBar.Thickness = 2 c.HealthBar.Visible = false
    c.Tracker = newDraw("Line") c.Tracker.Visible = false
    c.Look = newDraw("Line") c.Look.Thickness = 1.5 c.Look.Visible = false
    c.Dot = newDraw("Circle") c.Dot.Filled = true c.Dot.NumSides = 20 c.Dot.Visible = false
    c.NameTxt = newDraw("Text") c.NameTxt.Center = true c.NameTxt.Outline = true c.NameTxt.Color = Color3.new(1, 1, 1) c.NameTxt.Visible = false
    c.DistTxt = newDraw("Text") c.DistTxt.Center = true c.DistTxt.Outline = true c.DistTxt.Visible = false
    c.WeaponTxt = newDraw("Text") c.WeaponTxt.Center = true c.WeaponTxt.Outline = true c.WeaponTxt.Color = Color3.fromRGB(255, 220, 120) c.WeaponTxt.Visible = false
    c.TeamTxt = newDraw("Text") c.TeamTxt.Center = true c.TeamTxt.Outline = true c.TeamTxt.Visible = false
    c.HpTxt = newDraw("Text") c.HpTxt.Center = true c.HpTxt.Outline = true c.HpTxt.Color = Color3.new(1, 1, 1) c.HpTxt.Visible = false
    c.Arrow = newDraw("Triangle") if c.Arrow then c.Arrow.Filled = true c.Arrow.Visible = false end
    c.RadarDot = newDraw("Circle") c.RadarDot.Filled = true c.RadarDot.NumSides = 12 c.RadarDot.Radius = 3 c.RadarDot.Visible = false
    c.VisTxt = newDraw("Text") c.VisTxt.Center = true c.VisTxt.Outline = true c.VisTxt.Visible = false
    c.VelTxt = newDraw("Text") c.VelTxt.Center = true c.VelTxt.Outline = true c.VelTxt.Color = Color3.fromRGB(200, 220, 255) c.VelTxt.Visible = false
    for i = 1, 3 do
        local tx = newDraw("Text")
        tx.Outline = true
        tx.Visible = false
        table.insert(c.Flags, tx)
    end
    espCache[plr] = c
end

local function HideESP(c)
    for _, k in ipairs(arrays) do
        for _, l in ipairs(c[k]) do l.Visible = false end
    end
    for _, k in ipairs(singles) do
        if k ~= "RadarDot" and c[k] then c[k].Visible = false end
    end
end

local function RemoveESP(plr)
    local c = espCache[plr]
    if c then
        for _, k in ipairs(arrays) do
            for _, l in ipairs(c[k]) do pcall(function() l:Remove() end) end
        end
        for _, k in ipairs(singles) do
            if c[k] then pcall(function() c[k]:Remove() end) end
        end
        espCache[plr] = nil
    end
    if chamsCache[plr] then
        chamsCache[plr]:Destroy()
        chamsCache[plr] = nil
    end
end

for _, p in ipairs(Players:GetPlayers()) do CreateESP(p) end
bind(Players.PlayerAdded, CreateESP)
bind(Players.PlayerRemoving, RemoveESP)

local function L(i, a, b, col, th, tr)
    local l = FOVPoly[i]
    if l then
        l.From = a l.To = b l.Color = col l.Thickness = th l.Transparency = tr l.Visible = true
    end
end

local function gradCol(col, f)
    if S.FOVGradient then
        local k = (math.sin((f + tick() * 0.25) * math.pi * 2) + 1) / 2
        return col:Lerp(S.FOVColor2, k)
    end
    return col
end

local function polyline(idx, pts, col, th, tr, closed)
    local n = #pts
    local last = closed and n or n - 1
    for i = 1, last do
        local b = closed and pts[(i % n) + 1] or pts[i + 1]
        L(idx, pts[i], b, gradCol(col, i / n), th, tr)
        idx = idx + 1
    end
    return idx
end

local function arcRing(idx, center, r, segs, rot, col, th, tr, fill, hueSpin)
    local step = math.pi * 2 / segs
    for i = 0, segs - 1 do
        local a1 = rot + i * step
        local a2 = a1 + step * fill
        local c = hueSpin and Color3.fromHSV((i / segs + tick() * 0.3) % 1, 1, 1) or gradCol(col, i / segs)
        L(idx, center + Vector2.new(math.cos(a1), math.sin(a1)) * r, center + Vector2.new(math.cos(a2), math.sin(a2)) * r, c, th, tr)
        idx = idx + 1
    end
    return idx
end

local function hideFOV()
    if FOVCircle then FOVCircle.Visible = false end
    if FOVCircle2 then FOVCircle2.Visible = false end
    if FOVGlowC then FOVGlowC.Visible = false end
    if FOVLabelTxt then FOVLabelTxt.Visible = false end
    for i = 1, #FOVPoly do FOVPoly[i].Visible = false end
    for i = 1, #FOVDots do FOVDots[i].Visible = false end
end

local function circleDraw(obj, center, r, col, th, tr, filled)
    obj.Position = center
    obj.Radius = r
    obj.Filled = filled or false
    obj.NumSides = 64
    obj.Thickness = th
    obj.Transparency = tr
    obj.Color = col
    obj.Visible = true
end

local function UpdateFOV(color)
    if not hasDrawing or not FOVCircle then return end
    hideFOV()
    if not (S.FOVShow and (S.Silent or S.Aimbot)) then return end
    local center = GetCenter()
    local r = S.FOVRadius
    local t = tick() * S.FOVAnim
    local rot = S.FOVSpin and tick() * S.FOVSpinSpeed or 0
    local style = S.FOVStyle
    local th, tr = S.FOVThickness, S.FOVTransparency
    if style == "Circle" then
        circleDraw(FOVCircle, center, r, color, th, tr, S.FOVFilled)
    elseif style == "Dot" then
        circleDraw(FOVCircle, center, 4, color, th, tr, true)
    elseif style == "Pulse" then
        local k = math.sin(t * 4) * 0.07
        circleDraw(FOVCircle, center, r * (1 + k), color, th, tr, false)
        circleDraw(FOVCircle2, center, r * (1 - k) * 0.92, color, 1, tr * 0.5, false)
    elseif style == "Dual Ring" then
        circleDraw(FOVCircle, center, r, color, th, tr, false)
        circleDraw(FOVCircle2, center, r * 0.8, color, 1, tr * 0.55, false)
    elseif style == "Dashed Circle" then
        arcRing(1, center, r, 32, rot + t, color, th, tr, 0.55)
    elseif style == "Rainbow Ring" then
        arcRing(1, center, r, 60, 0, color, th, tr, 1.05, true)
    elseif style == "Radar Sweep" then
        circleDraw(FOVCircle, center, r, color, th, tr, false)
        circleDraw(FOVCircle2, center, r * 0.5, color, 1, tr * 0.4, false)
        local a = t * 2.5
        for i = 0, 9 do
            local ang = a - i * 0.1
            L(i + 1, center, center + Vector2.new(math.cos(ang), math.sin(ang)) * r, color, th, tr * (1 - i / 10))
        end
    elseif style == "Orbit Dots" then
        circleDraw(FOVCircle, center, r, color, 1, tr * 0.6, false)
        for i = 1, 5 do
            local d = FOVDots[i]
            if d then
                local ang = t * 1.5 + (i - 1) * (math.pi * 2 / 5)
                d.Position = center + Vector2.new(math.cos(ang), math.sin(ang)) * r
                d.Radius = 5
                d.Color = color
                d.Transparency = tr
                d.Visible = true
            end
        end
    elseif style == "Brackets" then
        local len = r * 0.35
        local pts = {
            {Vector2.new(-1, -1), Vector2.new(1, 0), Vector2.new(0, 1)},
            {Vector2.new(1, -1), Vector2.new(-1, 0), Vector2.new(0, 1)},
            {Vector2.new(-1, 1), Vector2.new(1, 0), Vector2.new(0, -1)},
            {Vector2.new(1, 1), Vector2.new(-1, 0), Vector2.new(0, -1)}
        }
        local pulse = 1 + math.sin(t * 3) * 0.05
        for i, p in ipairs(pts) do
            local corner = center + p[1] * r * pulse
            L(i * 2 - 1, corner, corner + p[2] * len, color, th, tr)
            L(i * 2, corner, corner + p[3] * len, color, th, tr)
        end
    elseif style == "Reticle" then
        circleDraw(FOVCircle, center, r, color, th, tr, false)
        for i = 0, 3 do
            local ang = rot + t * 1.2 + i * math.pi / 2
            local d = Vector2.new(math.cos(ang), math.sin(ang))
            L(i + 1, center + d * r * 0.72, center + d * r * 1.12, color, th, tr)
        end
        arcRing(5, center, r * 0.55, 12, -t * 1.5, color, 1, tr * 0.7, 0.5)
    elseif style == "Double Hex" then
        arcRing(1, center, r, 6, t * 0.8, color, th, tr, 1)
        arcRing(7, center, r * 0.78, 6, -t * 1.2, color, th, tr * 0.7, 1)
    elseif style == "Wave Ring" then
        local pts = {}
        local n = 72
        for i = 0, n - 1 do
            local a = rot + i * math.pi * 2 / n
            local rr = r + math.sin(a * 8 + t * 4) * (r * 0.04)
            pts[#pts + 1] = center + Vector2.new(math.cos(a), math.sin(a)) * rr
        end
        polyline(1, pts, color, th, tr, true)
    elseif style == "Heartbeat" then
        local beat = math.max(0, math.sin(t * 5)) ^ 6
        circleDraw(FOVCircle, center, r * (1 + beat * 0.1), color, th, tr, false)
        circleDraw(FOVCircle2, center, r * (1 + beat * 0.1) * 0.7, color, 1, tr * 0.4 * (1 - beat), false)
    elseif style == "Atom" then
        local idx = 1
        for k = 0, 2 do
            local pts = {}
            local phi = k * math.pi / 3 + rot + t * 0.5
            for i = 0, 23 do
                local a = i * math.pi * 2 / 24
                local x, y = math.cos(a) * r, math.sin(a) * r * 0.35
                pts[#pts + 1] = center + Vector2.new(x * math.cos(phi) - y * math.sin(phi), x * math.sin(phi) + y * math.cos(phi))
            end
            idx = polyline(idx, pts, color, th, tr, true)
        end
        local d = FOVDots[1]
        if d then d.Position = center d.Radius = 4 d.Color = color d.Transparency = tr d.Visible = true end
    elseif style == "Spiral" then
        local pts = {}
        local n = 64
        for i = 0, n do
            local f = i / n
            local a = rot + t * 1.5 + f * math.pi * 5
            pts[#pts + 1] = center + Vector2.new(math.cos(a), math.sin(a)) * (r * (0.08 + 0.92 * f))
        end
        polyline(1, pts, color, th, tr, false)
    elseif style == "Loading Arc" then
        local idx = arcRing(1, center, r, 48, 0, color, 1, tr * 0.35, 1.02)
        local a0 = t * 3.5
        for i = 0, 15 do
            local a1 = a0 + i * 0.11
            local a2 = a1 + 0.11
            L(idx, center + Vector2.new(math.cos(a1), math.sin(a1)) * r, center + Vector2.new(math.cos(a2), math.sin(a2)) * r, gradCol(color, i / 16), th + 1, tr)
            idx = idx + 1
        end
    elseif style == "Triple Ring" then
        local idx = arcRing(1, center, r, 24, rot + t, color, th, tr, 0.6)
        idx = arcRing(idx, center, r * 0.8, 20, -(rot + t * 1.4), color, th, tr * 0.8, 0.5)
        arcRing(idx, center, r * 0.6, 16, rot + t * 2, color, th, tr * 0.6, 0.4)
    elseif style == "Gear" then
        local pts = {}
        local n = 48
        for i = 0, n - 1 do
            local a = rot + t * 0.6 + i * math.pi * 2 / n
            local up = (i % 4 == 1) or (i % 4 == 2)
            local rr = up and r or r * 0.86
            pts[#pts + 1] = center + Vector2.new(math.cos(a), math.sin(a)) * rr
        end
        local idx = polyline(1, pts, color, th, tr, true)
        arcRing(idx, center, r * 0.3, 8, -t, color, 1, tr * 0.7, 1)
    elseif style == "Sniper Scope" then
        circleDraw(FOVCircle, center, r, color, th, tr, false)
        local idx = 1
        for i = 0, 3 do
            local ang = i * math.pi / 2 + rot
            local d = Vector2.new(math.cos(ang), math.sin(ang))
            local perp = Vector2.new(-d.Y, d.X)
            L(idx, center + d * r * 0.12, center + d * r, color, 1, tr)
            idx = idx + 1
            for _, f in ipairs({0.35, 0.6, 0.85}) do
                local pt = center + d * r * f
                L(idx, pt - perp * 5, pt + perp * 5, color, 1.5, tr)
                idx = idx + 1
            end
        end
        local dot = FOVDots[1]
        if dot then dot.Position = center dot.Radius = 2 dot.Color = color dot.Transparency = tr dot.Visible = true end
    elseif style == "Flower" then
        local pts = {}
        local n = 96
        local spin = rot + t * 0.5
        for i = 0, n - 1 do
            local a = spin + i * math.pi * 2 / n
            local rr = r * (0.7 + 0.3 * math.cos(6 * (a - spin)))
            pts[#pts + 1] = center + Vector2.new(math.cos(a), math.sin(a)) * rr
        end
        polyline(1, pts, color, th, tr, true)
    elseif style == "Compass" then
        circleDraw(FOVCircle, center, r, color, th, tr, false)
        local base = rot + t * 0.3
        for i = 0, 35 do
            local a = base + i * math.pi / 18
            local d = Vector2.new(math.cos(a), math.sin(a))
            local len = (i % 9 == 0) and 0.14 or ((i % 3 == 0) and 0.08 or 0.04)
            L(i + 1, center + d * r, center + d * r * (1 - len), gradCol(color, i / 36), (i % 9 == 0) and th + 1 or 1, tr)
        end
    elseif style == "Tech Ring" then
        circleDraw(FOVCircle, center, r * 1.06, color, 1, tr * 0.5, false)
        local idx = arcRing(1, center, r, 8, rot + t, color, th + 1, tr, 0.6)
        idx = arcRing(idx, center, r * 0.88, 12, -(rot + t * 1.4), color, th, tr * 0.8, 0.3)
        arcRing(idx, center, r * 0.74, 24, rot + t * 2, color, 1, tr * 0.6, 0.45)
    elseif style == "Bullseye" then
        circleDraw(FOVCircle, center, r, color, th, tr, false)
        circleDraw(FOVCircle2, center, r * 0.66, color, 1, tr * 0.7, false)
        arcRing(1, center, r * 0.33, 32, 0, color, 1, tr * 0.5, 1.05)
        local bd = FOVDots[1]
        if bd then
            bd.Position = center
            bd.Radius = 3 + math.sin(t * 5) * 1.5
            bd.Color = color
            bd.Transparency = tr
            bd.Visible = true
        end
    elseif style == "Scanner" then
        circleDraw(FOVCircle, center, r, color, th, tr, false)
        local dy = math.sin(t * 2) * r * 0.95
        local hw = math.sqrt(math.max(r * r - dy * dy, 0))
        L(1, center + Vector2.new(-hw, dy), center + Vector2.new(hw, dy), color, th, tr)
        local dirn = (math.cos(t * 2) >= 0) and 1 or -1
        for i = 1, 4 do
            local dy2 = dy - i * 6 * dirn
            local hw2 = math.sqrt(math.max(r * r - dy2 * dy2, 0))
            L(i + 1, center + Vector2.new(-hw2, dy2), center + Vector2.new(hw2, dy2), color, 1, tr * (1 - i / 5))
        end
    elseif style == "Quad Arc" then
        local qi = 1
        for q = 0, 3 do
            for k = 0, 4 do
                local a1 = rot + t * 1.2 + q * math.pi / 2 + k * 0.18
                local a2 = a1 + 0.18
                L(qi, center + Vector2.new(math.cos(a1), math.sin(a1)) * r, center + Vector2.new(math.cos(a2), math.sin(a2)) * r, gradCol(color, qi / 32), th, tr)
                qi = qi + 1
            end
        end
        for q = 0, 3 do
            for k = 0, 2 do
                local a1 = -(rot + t * 1.6) + q * math.pi / 2 + k * 0.18
                local a2 = a1 + 0.18
                L(qi, center + Vector2.new(math.cos(a1), math.sin(a1)) * r * 0.8, center + Vector2.new(math.cos(a2), math.sin(a2)) * r * 0.8, color, th, tr * 0.7)
                qi = qi + 1
            end
        end
    elseif style == "Lock Ring" then
        circleDraw(FOVCircle, center, r, color, 1, tr * 0.8, false)
        local kk = 0.12 + math.abs(math.sin(t * 3)) * 0.08
        for i = 0, 3 do
            local a = rot + i * math.pi / 2 + math.pi / 4
            local d = Vector2.new(math.cos(a), math.sin(a))
            local pp = Vector2.new(-d.Y, d.X)
            local tip = center + d * r * (1 - kk)
            local base = center + d * r * 1.06
            L(i * 2 + 1, tip, base + pp * 8, color, th, tr)
            L(i * 2 + 2, tip, base - pp * 8, color, th, tr)
        end
    elseif style == "Nested Squares" then
        arcRing(1, center, r * 1.15, 4, rot + t * 0.6 + math.pi / 4, color, th, tr, 1)
        arcRing(5, center, r * 0.85, 4, -(rot + t * 0.9) + math.pi / 4, color, th, tr * 0.8, 1)
        arcRing(9, center, r * 0.55, 4, rot + t * 1.3 + math.pi / 4, color, th, tr * 0.6, 1)
    elseif style == "Square" then
        arcRing(1, center, r * 1.2, 4, rot + math.pi / 4, color, th, tr, 1)
    elseif style == "Diamond" then
        arcRing(1, center, r, 4, rot, color, th, tr, 1)
    elseif style == "Triangle" then
        arcRing(1, center, r, 3, rot - math.pi / 2, color, th, tr, 1)
    elseif style == "Pentagon" then
        arcRing(1, center, r, 5, rot - math.pi / 2, color, th, tr, 1)
    elseif style == "Hexagon" then
        arcRing(1, center, r, 6, rot, color, th, tr, 1)
    elseif style == "Octagon" then
        arcRing(1, center, r, 8, rot, color, th, tr, 1)
    elseif style == "Star" then
        for i = 1, 10 do
            local r1 = (i % 2 == 1) and r or r * 0.45
            local r2 = ((i + 1) % 2 == 1) and r or r * 0.45
            local a1 = rot - math.pi / 2 + (i - 1) * (math.pi / 5)
            local a2 = rot - math.pi / 2 + i * (math.pi / 5)
            L(i, center + Vector2.new(math.cos(a1), math.sin(a1)) * r1, center + Vector2.new(math.cos(a2), math.sin(a2)) * r2, color, th, tr)
        end
    elseif style == "Crosshair" then
        for i = 0, 3 do
            local ang = rot + i * math.pi / 2
            local d = Vector2.new(math.cos(ang), math.sin(ang))
            L(i + 1, center + d * r * 0.25, center + d * r, color, th, tr)
        end
    end
    if S.FOVGlow and FOVGlowC and FOVCircle.Visible then
        circleDraw(FOVGlowC, FOVCircle.Position, FOVCircle.Radius, color, th + 5, tr * 0.22, false)
    end
    if S.FOVLabel and FOVLabelTxt then
        local txt = "FOV " .. r .. " · " .. string.upper(style)
        if CurrentTarget and CurrentPart then
            local mine = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            local d = mine and math.floor((CurrentPart.Position - mine.Position).Magnitude) or 0
            txt = "▶ " .. (CurrentTarget.DisplayName ~= "" and CurrentTarget.DisplayName or CurrentTarget.Name) .. "  [" .. d .. "m]"
        end
        FOVLabelTxt.Text = txt
        FOVLabelTxt.Size = 14
        FOVLabelTxt.Center = true
        FOVLabelTxt.Outline = true
        FOVLabelTxt.Color = color
        FOVLabelTxt.Transparency = 1
        FOVLabelTxt.Position = center + Vector2.new(0, r + 10)
        FOVLabelTxt.Visible = true
    end
end

local function UpdateCrosshair()
    if not hasDrawing or not CHCircle then return end
    for _, l in ipairs(CHLines) do l.Visible = false end
    CHCircle.Visible = false
    CHDotObj.Visible = false
    if not S.CH then return end
    local vs = Camera.ViewportSize
    local center = Vector2.new(vs.X / 2, vs.Y / 2)
    local col = S.CHRainbow and rainbow(0.4) or S.CHColor
    local rot = S.CHSpin and tick() * 3 or 0
    local style = S.CHStyle
    if style == "Cross" or style == "X" or style == "Spinner" then
        local base = (style == "X") and math.pi / 4 or ((style == "Spinner") and tick() * 4 or 0)
        for i = 1, 4 do
            local ang = base + rot + (i - 1) * math.pi / 2
            local d = Vector2.new(math.cos(ang), math.sin(ang))
            local l = CHLines[i]
            l.From = center + d * S.CHGap
            l.To = center + d * (S.CHGap + S.CHSize)
            l.Color = col l.Thickness = S.CHThick l.Transparency = 1 l.Visible = true
        end
    elseif style == "Diamond" then
        for i = 1, 4 do
            local a1 = rot + (i - 1) * math.pi / 2
            local a2 = rot + i * math.pi / 2
            local l = CHLines[i]
            l.From = center + Vector2.new(math.cos(a1), math.sin(a1)) * S.CHSize
            l.To = center + Vector2.new(math.cos(a2), math.sin(a2)) * S.CHSize
            l.Color = col l.Thickness = S.CHThick l.Transparency = 1 l.Visible = true
        end
    elseif style == "Circle" then
        CHCircle.Position = center
        CHCircle.Radius = S.CHSize
        CHCircle.Filled = false
        CHCircle.NumSides = 40
        CHCircle.Thickness = S.CHThick
        CHCircle.Color = col
        CHCircle.Transparency = 1
        CHCircle.Visible = true
    end
    if S.CHDot or style == "Dot Only" then
        CHDotObj.Position = center
        CHDotObj.Radius = 1.8
        CHDotObj.Filled = true
        CHDotObj.NumSides = 12
        CHDotObj.Color = col
        CHDotObj.Transparency = 1
        CHDotObj.Visible = true
    end
end

local function hideRadar()
    if not RadarBg then return end
    RadarBg.Visible = false RadarRing.Visible = false RadarRing2.Visible = false
    RadarH.Visible = false RadarV.Visible = false RadarSweep.Visible = false RadarCenter.Visible = false
    RadarCone1.Visible = false RadarCone2.Visible = false
    for _, c in pairs(espCache) do c.RadarDot.Visible = false end
end

local function UpdateRadar(espColor)
    if not hasDrawing or not RadarBg then return end
    if not S.Radar then hideRadar() return end
    local center = Vector2.new(S.RadarX, S.RadarY)
    local R = S.RadarSize
    local col = S.RadarColor
    RadarBg.Position = center RadarBg.Radius = R RadarBg.Filled = true RadarBg.NumSides = 48
    RadarBg.Color = Color3.fromRGB(8, 10, 20) RadarBg.Transparency = 0.55 RadarBg.Visible = true
    RadarRing.Position = center RadarRing.Radius = R RadarRing.Filled = false RadarRing.NumSides = 48
    RadarRing.Thickness = 2 RadarRing.Color = col RadarRing.Transparency = 1 RadarRing.Visible = true
    RadarRing2.Position = center RadarRing2.Radius = R / 2 RadarRing2.Filled = false RadarRing2.NumSides = 36
    RadarRing2.Thickness = 1 RadarRing2.Color = col RadarRing2.Transparency = 0.35 RadarRing2.Visible = true
    RadarH.From = center - Vector2.new(R, 0) RadarH.To = center + Vector2.new(R, 0) RadarH.Color = col RadarH.Thickness = 1 RadarH.Transparency = 0.35 RadarH.Visible = true
    RadarV.From = center - Vector2.new(0, R) RadarV.To = center + Vector2.new(0, R) RadarV.Color = col RadarV.Thickness = 1 RadarV.Transparency = 0.35 RadarV.Visible = true
    local sa = tick() * 2
    RadarSweep.From = center RadarSweep.To = center + Vector2.new(math.cos(sa), math.sin(sa)) * R
    RadarSweep.Color = col RadarSweep.Thickness = 1.5 RadarSweep.Transparency = 0.6 RadarSweep.Visible = true
    RadarCenter.Position = center RadarCenter.Radius = 3 RadarCenter.Filled = true RadarCenter.NumSides = 12
    RadarCenter.Color = Color3.new(1, 1, 1) RadarCenter.Transparency = 1 RadarCenter.Visible = true

    local myChar = LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local flat, right
    if S.RadarRotate then
        flat = FlatLook()
        right = flat:Cross(Vector3.yAxis)
    else
        flat = Vector3.new(0, 0, -1)
        right = Vector3.new(1, 0, 0)
    end
    if S.RadarCone and RadarCone1 then
        local fwd = Vector2.new(0, -1)
        if not S.RadarRotate then
            local lv = Camera.CFrame.LookVector
            local v = Vector2.new(lv.X, lv.Z)
            if v.Magnitude > 0.01 then fwd = v.Unit end
        end
        local function rot2(v, a)
            return Vector2.new(v.X * math.cos(a) - v.Y * math.sin(a), v.X * math.sin(a) + v.Y * math.cos(a))
        end
        RadarCone1.From = center RadarCone1.To = center + rot2(fwd, -0.6) * R
        RadarCone2.From = center RadarCone2.To = center + rot2(fwd, 0.6) * R
        for _, l in ipairs({RadarCone1, RadarCone2}) do
            l.Color = col l.Thickness = 1.5 l.Transparency = 0.8 l.Visible = true
        end
    elseif RadarCone1 then
        RadarCone1.Visible = false RadarCone2.Visible = false
    end
    for plr, c in pairs(espCache) do
        local char = plr.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if myRoot and hrp and IsAlive(char) and IsEnemy(plr, S.ESPTeamCheck) then
            local rel = hrp.Position - myRoot.Position
            local v = Vector2.new(rel:Dot(right), -rel:Dot(flat)) / S.RadarRange * R
            if v.Magnitude > R then v = v.Unit * R end
            c.RadarDot.Position = center + v
            c.RadarDot.Color = espColor
            c.RadarDot.Visible = true
        else
            c.RadarDot.Visible = false
        end
    end
end

local function trackerOrigin()
    local vs = Camera.ViewportSize
    local o = S.TrackerOrigin
    if o == "Top" then return Vector2.new(vs.X / 2, 0)
    elseif o == "Center" then return Vector2.new(vs.X / 2, vs.Y / 2)
    elseif o == "Mouse" then return UserInputService:GetMouseLocation() end
    return Vector2.new(vs.X / 2, vs.Y)
end

local function UpdateChams(plr, char, valid, accent)
    if S.ESP and S.Chams and valid then
        local h = chamsCache[plr]
        if not h then
            h = Instance.new("Highlight")
            h.Parent = guiParent()
            chamsCache[plr] = h
        end
        h.Adornee = char
        h.DepthMode = S.ChamsThrough and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
        h.FillColor = S.ESPRainbow and accent or S.ChamsFillColor
        h.OutlineColor = S.ESPRainbow and accent or S.ChamsOutlineColor
        local ft = S.ChamsFill
        if S.ChamsPulse then ft = math.clamp(ft + math.sin(tick() * 4) * 0.25, 0, 1) end
        h.FillTransparency = ft
        h.OutlineTransparency = 0
        h.Enabled = true
    elseif chamsCache[plr] then
        chamsCache[plr].Enabled = false
    end
end

local function ApplyAlpha(c, a)
    for _, k in ipairs(arrays) do
        for _, l in ipairs(c[k]) do l.Transparency = a end
    end
    for _, k in ipairs({"Square", "Outline", "HealthBar", "Tracker", "Dot", "NameTxt", "DistTxt", "WeaponTxt", "HpTxt", "TeamTxt", "Look", "Arrow", "VisTxt", "VelTxt"}) do
        if c[k] then c[k].Transparency = a end
    end
    c.HealthBg.Transparency = a
    c.Glow.Transparency = a * 0.3
    c.Fill.Transparency = a * S.BoxFillOpacity
    c.NameBg.Transparency = a * 0.5
end

local function UpdateESP(accent)
    for plr, c in pairs(espCache) do
        local char = plr.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local head = char and char:FindFirstChild("Head")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local valid = char and hrp and head and hum and hum.Health > 0 and IsEnemy(plr, S.ESPTeamCheck)

        UpdateChams(plr, char, valid, accent)

        if not (S.ESP and valid) then
            HideESP(c)
        else
            local dist = (Camera.CFrame.Position - hrp.Position).Magnitude
            if dist > S.ESPMaxDist then
                HideESP(c)
            else
                local color = accent
                if S.ESPTeamColor and plr.Team and plr.TeamColor then color = plr.TeamColor.Color end
                if S.ESPVisCheck then
                    color = IsVisible(hrp, char) and S.ESPVisibleColor or S.ESPColor
                end
                if S.ESPTargetHighlight and CurrentTarget == plr then color = S.ESPTargetColor end
                local sp, on = Camera:WorldToViewportPoint(hrp.Position)
                local hp = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.6, 0))
                local lp = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
                local alpha = 1
                if S.ESPFade then alpha = math.clamp(1 - (dist / math.max(S.ESPMaxDist, 1)) * 0.75, 0.25, 1) end
                if S.ESPFOVDim and (Vector2.new(sp.X, sp.Y) - GetCenter()).Magnitude > S.FOVRadius then alpha = alpha * 0.45 end
                if not on then
                    HideESP(c)
                    if S.Arrows and c.Arrow then
                        local rel = Camera.CFrame:PointToObjectSpace(hrp.Position)
                        local dir = Vector2.new(rel.X, rel.Z)
                        if dir.Magnitude < 0.001 then dir = Vector2.new(0, 1) end
                        dir = dir.Unit
                        local vs = Camera.ViewportSize
                        local pos = vs / 2 + dir * S.ArrowRadius
                        local perp = Vector2.new(-dir.Y, dir.X)
                        local sz = S.ArrowSize
                        c.Arrow.PointA = pos + dir * sz
                        c.Arrow.PointB = pos - dir * sz * 0.5 + perp * sz * 0.6
                        c.Arrow.PointC = pos - dir * sz * 0.5 - perp * sz * 0.6
                        c.Arrow.Color = color
                        c.Arrow.Transparency = alpha
                        c.Arrow.Visible = true
                    end
                else
                    if c.Arrow then c.Arrow.Visible = false end
                    local height = math.abs(lp.Y - hp.Y)
                    local width = height / 1.8
                    local tl = Vector2.new(sp.X - width / 2, hp.Y)
                    local tr = Vector2.new(sp.X + width / 2, hp.Y)
                    local bl = Vector2.new(sp.X - width / 2, lp.Y)
                    local br = Vector2.new(sp.X + width / 2, lp.Y)
                    local bt = S.BoxThick

                    local style = S.BoxStyle
                    if S.Box and style == "Corner" then
                        local cx, cy = width * S.CornerLen, height * S.CornerLen
                        local pts = {
                            {tl, Vector2.new(tl.X + cx, tl.Y)}, {tl, Vector2.new(tl.X, tl.Y + cy)},
                            {tr, Vector2.new(tr.X - cx, tr.Y)}, {tr, Vector2.new(tr.X, tr.Y + cy)},
                            {bl, Vector2.new(bl.X + cx, bl.Y)}, {bl, Vector2.new(bl.X, bl.Y - cy)},
                            {br, Vector2.new(br.X - cx, br.Y)}, {br, Vector2.new(br.X, br.Y - cy)}
                        }
                        for i, seg in ipairs(pts) do
                            local l = c.Corner[i]
                            l.From = seg[1] l.To = seg[2] l.Color = color l.Thickness = bt l.Visible = true
                        end
                    else
                        for _, l in ipairs(c.Corner) do l.Visible = false end
                    end
                    if S.Box and (style == "Full" or style == "Filled") then
                        if S.BoxOutline then
                            c.Outline.Position = tl - Vector2.new(1, 1)
                            c.Outline.Size = Vector2.new(width + 2, height + 2)
                            c.Outline.Thickness = bt + 2
                            c.Outline.Visible = true
                        else
                            c.Outline.Visible = false
                        end
                        c.Square.Position = tl c.Square.Size = Vector2.new(width, height) c.Square.Color = color c.Square.Thickness = bt c.Square.Visible = true
                        if style == "Filled" then
                            c.Fill.Position = tl c.Fill.Size = Vector2.new(width, height) c.Fill.Color = color c.Fill.Visible = true
                        else
                            c.Fill.Visible = false
                        end
                        if S.BoxGlow then
                            c.Glow.Position = tl - Vector2.new(1, 1) c.Glow.Size = Vector2.new(width + 2, height + 2) c.Glow.Color = color c.Glow.Visible = true
                        else
                            c.Glow.Visible = false
                        end
                    else
                        c.Square.Visible = false c.Fill.Visible = false c.Glow.Visible = false c.Outline.Visible = false
                    end
                    if S.Box and style == "3D" then
                        local cf = hrp.CFrame
                        local pts, ok = {}, true
                        for i = 0, 7 do
                            local x = (i % 2 == 0) and -2 or 2
                            local y = (math.floor(i / 2) % 2 == 0) and -3 or 2.7
                            local z = (math.floor(i / 4) % 2 == 0) and -1.3 or 1.3
                            local p = Camera:WorldToViewportPoint(cf:PointToWorldSpace(Vector3.new(x, y, z)))
                            if p.Z <= 0 then ok = false end
                            pts[i] = Vector2.new(p.X, p.Y)
                        end
                        for i, e in ipairs(boxEdges) do
                            local l = c.Box3D[i]
                            if ok then
                                l.From = pts[e[1]] l.To = pts[e[2]] l.Color = color l.Thickness = bt l.Visible = true
                            else
                                l.Visible = false
                            end
                        end
                    else
                        for _, l in ipairs(c.Box3D) do l.Visible = false end
                    end

                    if S.Skeleton then
                        local bones = char:FindFirstChild("UpperTorso") and r15Bones or r6Bones
                        for i = 1, #c.Skeleton do
                            local l = c.Skeleton[i]
                            local b = bones[i]
                            local shown = false
                            if b then
                                local p1, p2 = char:FindFirstChild(b[1]), char:FindFirstChild(b[2])
                                if p1 and p2 then
                                    local s1, o1 = Camera:WorldToViewportPoint(p1.Position)
                                    local s2, o2 = Camera:WorldToViewportPoint(p2.Position)
                                    if o1 and o2 then
                                        l.From = Vector2.new(s1.X, s1.Y) l.To = Vector2.new(s2.X, s2.Y) l.Color = color l.Thickness = S.SkelThick l.Visible = true
                                        shown = true
                                    end
                                end
                            end
                            if not shown then l.Visible = false end
                        end
                    else
                        for _, l in ipairs(c.Skeleton) do l.Visible = false end
                    end

                    if S.Health then
                        local pct = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                        local bx = (S.HealthSide == "Right") and (tr.X + 5) or (tl.X - 5)
                        c.HealthBg.From = Vector2.new(bx, tl.Y - 1) c.HealthBg.To = Vector2.new(bx, bl.Y + 1) c.HealthBg.Visible = true
                        c.HealthBar.From = Vector2.new(bx, bl.Y) c.HealthBar.To = Vector2.new(bx, bl.Y - height * pct)
                        c.HealthBar.Color = Color3.fromRGB(255 * (1 - pct), 255 * pct, 40) c.HealthBar.Visible = true
                    else
                        c.HealthBg.Visible = false c.HealthBar.Visible = false
                    end
                    if S.HealthText then
                        local hx = (S.HealthSide == "Right") and (tr.X + 20) or (tl.X - 20)
                        c.HpTxt.Text = tostring(math.floor(hum.Health))
                        c.HpTxt.Size = S.ESPTextSize - 2
                        c.HpTxt.Position = Vector2.new(hx, tl.Y + height / 2 - 6)
                        c.HpTxt.Visible = true
                    else c.HpTxt.Visible = false end

                    for _, k in ipairs({"NameTxt", "DistTxt", "WeaponTxt", "TeamTxt", "HpTxt", "VisTxt", "VelTxt"}) do
                        if c[k] then c[k].Font = S.ESPFont end
                    end
                    if S.Name then
                        local nm
                        if S.NameStyle == "Username" then
                            nm = plr.Name
                        elseif S.NameStyle == "Both" then
                            nm = plr.DisplayName .. " (@" .. plr.Name .. ")"
                        else
                            nm = (plr.DisplayName ~= "" and plr.DisplayName or plr.Name)
                        end
                        local ny = tl.Y - S.ESPTextSize - 2
                        if S.NameBg then
                            local w = #nm * S.ESPTextSize * 0.55 + 10
                            c.NameBg.Position = Vector2.new(sp.X - w / 2, ny - 1)
                            c.NameBg.Size = Vector2.new(w, S.ESPTextSize + 3)
                            c.NameBg.Visible = true
                        else
                            c.NameBg.Visible = false
                        end
                        c.NameTxt.Text = nm
                        c.NameTxt.Size = S.ESPTextSize
                        c.NameTxt.Position = Vector2.new(sp.X, ny)
                        c.NameTxt.Visible = true
                    else
                        c.NameTxt.Visible = false
                        c.NameBg.Visible = false
                    end
                    local by = bl.Y + 2
                    if S.Distance then
                        c.DistTxt.Text = math.floor(dist) .. "m"
                        c.DistTxt.Size = S.ESPTextSize - 2
                        c.DistTxt.Color = color
                        c.DistTxt.Position = Vector2.new(sp.X, by)
                        c.DistTxt.Visible = true
                        by = by + S.ESPTextSize
                    else c.DistTxt.Visible = false end
                    if S.Weapon then
                        local tool = char:FindFirstChildOfClass("Tool")
                        c.WeaponTxt.Text = tool and tool.Name or "None"
                        c.WeaponTxt.Size = S.ESPTextSize - 2
                        c.WeaponTxt.Position = Vector2.new(sp.X, by)
                        c.WeaponTxt.Visible = true
                        by = by + S.ESPTextSize
                    else c.WeaponTxt.Visible = false end
                    if S.TeamName then
                        c.TeamTxt.Text = plr.Team and plr.Team.Name or "No Team"
                        c.TeamTxt.Size = S.ESPTextSize - 2
                        c.TeamTxt.Color = (plr.Team and plr.TeamColor) and plr.TeamColor.Color or Color3.new(1, 1, 1)
                        c.TeamTxt.Position = Vector2.new(sp.X, by)
                        c.TeamTxt.Visible = true
                    else c.TeamTxt.Visible = false end
                    if S.VisText then
                        local seen = IsVisible(hrp, char)
                        c.VisTxt.Text = seen and "VISIBLE" or "HIDDEN"
                        c.VisTxt.Size = S.ESPTextSize - 3
                        c.VisTxt.Color = seen and Color3.fromRGB(80, 255, 120) or Color3.fromRGB(255, 80, 80)
                        c.VisTxt.Position = Vector2.new(sp.X, by)
                        c.VisTxt.Visible = true
                        by = by + S.ESPTextSize - 1
                    else c.VisTxt.Visible = false end
                    if S.VelText then
                        c.VelTxt.Text = math.floor(hrp.AssemblyLinearVelocity.Magnitude) .. " st/s"
                        c.VelTxt.Size = S.ESPTextSize - 3
                        c.VelTxt.Position = Vector2.new(sp.X, by)
                        c.VelTxt.Visible = true
                        by = by + S.ESPTextSize - 1
                    else c.VelTxt.Visible = false end
                    if S.Flags then
                        local list = {}
                        if CurrentTarget == plr then list[#list + 1] = {"LOCKED", Color3.fromRGB(255, 60, 60)} end
                        if hum.Health / math.max(hum.MaxHealth, 1) < 0.3 then list[#list + 1] = {"LOW HP", Color3.fromRGB(255, 170, 0)} end
                        if hum.FloorMaterial == Enum.Material.Air then list[#list + 1] = {"AIR", Color3.fromRGB(120, 200, 255)} end
                        if not char:FindFirstChildOfClass("Tool") then list[#list + 1] = {"UNARMED", Color3.fromRGB(200, 200, 200)} end
                        local fx = tr.X + 6 + ((S.Health and S.HealthSide == "Right") and 8 or 0)
                        for i, tx in ipairs(c.Flags) do
                            local f = list[i]
                            if f then
                                tx.Text = f[1]
                                tx.Color = f[2]
                                tx.Size = math.max(S.ESPTextSize - 4, 8)
                                tx.Position = Vector2.new(fx, tl.Y + (i - 1) * (S.ESPTextSize - 2))
                                tx.Visible = true
                            else
                                tx.Visible = false
                            end
                        end
                    else
                        for _, tx in ipairs(c.Flags) do tx.Visible = false end
                    end

                    if S.Tracker then
                        c.Tracker.From = trackerOrigin()
                        local tpoint = Vector2.new(sp.X, bl.Y)
                        if S.TrackerTarget == "Head" then tpoint = Vector2.new(sp.X, tl.Y)
                        elseif S.TrackerTarget == "Torso" then tpoint = Vector2.new(sp.X, sp.Y) end
                        c.Tracker.To = tpoint
                        c.Tracker.Thickness = 1.5
                        c.Tracker.Color = color c.Tracker.Visible = true
                    else c.Tracker.Visible = false end

                    if S.HeadDot then
                        local hs = Camera:WorldToViewportPoint(head.Position)
                        c.Dot.Position = Vector2.new(hs.X, hs.Y)
                        c.Dot.Radius = math.clamp(height / 14, 2, 8)
                        c.Dot.Color = color c.Dot.Visible = true
                    else c.Dot.Visible = false end

                    if S.LookLine then
                        local a = Camera:WorldToViewportPoint(head.Position)
                        local b = Camera:WorldToViewportPoint(head.Position + head.CFrame.LookVector * S.LookLength)
                        if a.Z > 0 and b.Z > 0 then
                            c.Look.From = Vector2.new(a.X, a.Y) c.Look.To = Vector2.new(b.X, b.Y) c.Look.Color = color c.Look.Visible = true
                        else c.Look.Visible = false end
                    else c.Look.Visible = false end
                    ApplyAlpha(c, alpha)
                end
            end
        end
    end
end

local HUDContainer
local HUDDefaultPos = UDim2.new(1, -400, 0.5, -100)
local HUDDetachedPos = HUDDefaultPos

local HUDGui = Instance.new("ScreenGui")
HUDGui.Name = "KodTargetHUD"
HUDGui.ResetOnSpawn = false
HUDGui.IgnoreGuiInset = true
HUDGui.DisplayOrder = 998
HUDGui.Parent = guiParent()

local HUD = Instance.new("Frame")
HUD.Name = "HUD"
HUD.Size = UDim2.fromOffset(380, 200)
HUD.Position = HUDDetachedPos
HUD.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
HUD.BackgroundTransparency = 0.05
HUD.BorderSizePixel = 0
HUD.Active = true
HUD.Parent = HUDGui
Instance.new("UICorner", HUD).CornerRadius = UDim.new(0, 10)
local HUDStroke = Instance.new("UIStroke", HUD)
HUDStroke.Thickness = 1.5
HUDStroke.Color = S.HUDColor
local HUDUIScale = Instance.new("UIScale", HUD)
local HUDGrad = Instance.new("UIGradient", HUD)
HUDGrad.Color = ColorSequence.new(Color3.fromRGB(18, 26, 48), Color3.fromRGB(4, 4, 10))
HUDGrad.Rotation = 90

local Brackets = {}
local function Corner(parent, px, py, len, th, inset)
    for i = 1, 2 do
        local f = Instance.new("Frame")
        f.Parent = parent
        f.AnchorPoint = Vector2.new(px, py)
        local ox = (px == 0) and inset or -inset
        local oy = (py == 0) and inset or -inset
        f.Position = UDim2.new(px, ox, py, oy)
        f.Size = (i == 1) and UDim2.fromOffset(len, th) or UDim2.fromOffset(th, len)
        f.BorderSizePixel = 0
        f.BackgroundColor3 = S.HUDColor
        f.ZIndex = 7
        table.insert(Brackets, f)
    end
end
local function Corners(parent, len, th, inset)
    Corner(parent, 0, 0, len, th, inset)
    Corner(parent, 1, 0, len, th, inset)
    Corner(parent, 0, 1, len, th, inset)
    Corner(parent, 1, 1, len, th, inset)
end
Corners(HUD, 14, 2, 3)

local function mkLabel(parent, pos, size, text, ts, align)
    local l = Instance.new("TextLabel")
    l.Parent = parent
    l.Position = pos
    l.Size = size
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.Code
    l.TextSize = ts
    l.Text = text
    l.TextColor3 = Color3.fromRGB(230, 235, 255)
    l.TextXAlignment = align or Enum.TextXAlignment.Left
    l.TextTruncate = Enum.TextTruncate.AtEnd
    return l
end

local HUDHeader = mkLabel(HUD, UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 0, 22), "◢ TARGET LOCK ◣", 13, Enum.TextXAlignment.Center)
HUDHeader.Active = true
HUDHeader.TextColor3 = S.HUDColor
HUDHeader.ZIndex = 3
local HUDDot = mkLabel(HUD, UDim2.fromOffset(12, 0), UDim2.fromOffset(60, 22), "● KOD", 10)
local HUDHeadR = mkLabel(HUD, UDim2.new(1, -170, 0, 0), UDim2.fromOffset(158, 22), "FOV", 10, Enum.TextXAlignment.Right)

local HUDLine = Instance.new("Frame")
HUDLine.Parent = HUD
HUDLine.Position = UDim2.new(0, 10, 0, 22)
HUDLine.Size = UDim2.new(1, -20, 0, 1)
HUDLine.BorderSizePixel = 0
HUDLine.BackgroundColor3 = S.HUDColor
HUDLine.BackgroundTransparency = 0.35

local Avatar = Instance.new("ImageLabel")
Avatar.Parent = HUD
Avatar.Position = UDim2.fromOffset(12, 32)
Avatar.Size = UDim2.fromOffset(72, 72)
Avatar.BackgroundColor3 = Color3.fromRGB(10, 12, 22)
Avatar.BorderSizePixel = 0
Avatar.Image = ""
Instance.new("UICorner", Avatar).CornerRadius = UDim.new(0, 8)
local AvatarStroke = Instance.new("UIStroke", Avatar)
AvatarStroke.Color = S.HUDColor
AvatarStroke.Thickness = 1
Corners(Avatar, 8, 2, 2)

local LockBadge = mkLabel(Avatar, UDim2.new(0, 0, 1, -15), UDim2.new(1, 0, 0, 15), "NO LOCK", 10, Enum.TextXAlignment.Center)
LockBadge.BackgroundTransparency = 0.35
LockBadge.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
LockBadge.ZIndex = 8

local HUDName = mkLabel(HUD, UDim2.fromOffset(96, 32), UDim2.fromOffset(150, 20), "NO TARGET", 15)
local HUDDist = mkLabel(HUD, UDim2.fromOffset(96, 52), UDim2.fromOffset(150, 16), "DIST // --", 12)
local HUDHp = mkLabel(HUD, UDim2.fromOffset(96, 88), UDim2.fromOffset(150, 14), "HP // --", 11)

local HPBg = Instance.new("Frame")
HPBg.Parent = HUD
HPBg.Position = UDim2.fromOffset(96, 72)
HPBg.Size = UDim2.fromOffset(150, 10)
HPBg.BackgroundColor3 = Color3.fromRGB(22, 26, 40)
HPBg.BorderSizePixel = 0
Instance.new("UICorner", HPBg).CornerRadius = UDim.new(1, 0)
local HPFill = Instance.new("Frame")
HPFill.Parent = HPBg
HPFill.Size = UDim2.fromScale(0, 1)
HPFill.BackgroundColor3 = Color3.fromRGB(80, 255, 120)
HPFill.BorderSizePixel = 0
Instance.new("UICorner", HPFill).CornerRadius = UDim.new(1, 0)
local HPGrad = Instance.new("UIGradient", HPFill)
HPGrad.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(150, 150, 150))
HPGrad.Rotation = 90
for i = 1, 4 do
    local d = Instance.new("Frame")
    d.Parent = HPBg
    d.Position = UDim2.fromScale(i / 5, 0)
    d.Size = UDim2.new(0, 1, 1, 0)
    d.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    d.BackgroundTransparency = 0.3
    d.BorderSizePixel = 0
    d.ZIndex = 3
end

local function mkChip(pos, size)
    local l = mkLabel(HUD, pos, size, "", 11, Enum.TextXAlignment.Center)
    l.BackgroundColor3 = S.HUDColor
    l.BackgroundTransparency = 0.88
    Instance.new("UICorner", l).CornerRadius = UDim.new(0, 5)
    local st = Instance.new("UIStroke", l)
    st.Color = S.HUDColor
    st.Transparency = 0.5
    return l, st
end
local ChipZone, ChipZoneStroke = mkChip(UDim2.fromOffset(12, 110), UDim2.fromOffset(112, 18))
local ChipPart, ChipPartStroke = mkChip(UDim2.fromOffset(130, 110), UDim2.fromOffset(116, 18))
local HUDWeapon = mkLabel(HUD, UDim2.fromOffset(12, 132), UDim2.fromOffset(235, 15), "WEAPON // --", 11)
local HUDState = mkLabel(HUD, UDim2.fromOffset(12, 148), UDim2.fromOffset(235, 15), "STATE // SEARCHING", 11)

local function mkGauge(y, text)
    mkLabel(HUD, UDim2.fromOffset(12, y), UDim2.fromOffset(32, 12), text, 10)
    local track = Instance.new("Frame")
    track.Parent = HUD
    track.Position = UDim2.fromOffset(46, y + 3)
    track.Size = UDim2.fromOffset(200, 6)
    track.BackgroundColor3 = Color3.fromRGB(22, 26, 40)
    track.BorderSizePixel = 0
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
    local fill = Instance.new("Frame")
    fill.Parent = track
    fill.Size = UDim2.fromScale(0, 1)
    fill.BackgroundColor3 = S.HUDColor
    fill.BorderSizePixel = 0
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
    return fill
end
local RangeFill = mkGauge(168, "RNG")
local HitFill = mkGauge(182, "HIT")

local BodyFrame = Instance.new("Frame")
BodyFrame.Parent = HUD
BodyFrame.Position = UDim2.fromOffset(254, 30)
BodyFrame.Size = UDim2.fromOffset(116, 162)
BodyFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
BodyFrame.BackgroundTransparency = 0.55
BodyFrame.ClipsDescendants = true
local BodyStroke = Instance.new("UIStroke", BodyFrame)
BodyStroke.Color = S.HUDColor
BodyStroke.Transparency = 0.5
Instance.new("UICorner", BodyFrame).CornerRadius = UDim.new(0, 8)
Corners(BodyFrame, 9, 2, 2)

for i = 1, 6 do
    local g = Instance.new("Frame")
    g.Parent = BodyFrame
    g.Position = UDim2.new(0, 0, i / 7, 0)
    g.Size = UDim2.new(1, 0, 0, 1)
    g.BackgroundColor3 = S.HUDColor
    g.BackgroundTransparency = 0.92
    g.BorderSizePixel = 0
end
for i = 1, 3 do
    local g = Instance.new("Frame")
    g.Parent = BodyFrame
    g.Position = UDim2.new(i / 4, 0, 0, 0)
    g.Size = UDim2.new(0, 1, 1, 0)
    g.BackgroundColor3 = S.HUDColor
    g.BackgroundTransparency = 0.92
    g.BorderSizePixel = 0
end

local BodyArea = Instance.new("Frame")
BodyArea.Parent = BodyFrame
BodyArea.Position = UDim2.fromOffset(8, 12)
BodyArea.Size = UDim2.new(1, -16, 1, -22)
BodyArea.BackgroundTransparency = 1
BodyArea.ClipsDescendants = true

local BodyImage = Instance.new("ImageLabel")
BodyImage.Parent = BodyArea
BodyImage.Size = UDim2.fromScale(1, 1)
BodyImage.BackgroundTransparency = 1
BodyImage.ScaleType = Enum.ScaleType.Fit
BodyImage.Visible = false

local ZoneTag = mkLabel(BodyFrame, UDim2.fromOffset(5, 1), UDim2.fromOffset(60, 11), "", 9)
ZoneTag.ZIndex = 9
ZoneTag.TextColor3 = S.HUDMarkColor

local Zones = {
    Head = {Vector2.new(0.38, 0.00), Vector2.new(0.24, 0.14), true},
    Neck = {Vector2.new(0.45, 0.14), Vector2.new(0.10, 0.04)},
    Torso = {Vector2.new(0.28, 0.19), Vector2.new(0.44, 0.26)},
    LowerTorso = {Vector2.new(0.31, 0.46), Vector2.new(0.38, 0.12)},
    LeftArm = {Vector2.new(0.10, 0.19), Vector2.new(0.16, 0.26)},
    RightArm = {Vector2.new(0.74, 0.19), Vector2.new(0.16, 0.26)},
    LeftHand = {Vector2.new(0.08, 0.46), Vector2.new(0.16, 0.10)},
    RightHand = {Vector2.new(0.76, 0.46), Vector2.new(0.16, 0.10)},
    LeftLeg = {Vector2.new(0.30, 0.59), Vector2.new(0.19, 0.27)},
    RightLeg = {Vector2.new(0.51, 0.59), Vector2.new(0.19, 0.27)},
    LeftFoot = {Vector2.new(0.28, 0.87), Vector2.new(0.21, 0.11)},
    RightFoot = {Vector2.new(0.51, 0.87), Vector2.new(0.21, 0.11)}
}
local ZoneNames = {
    Head = "HEAD", Torso = "CHEST", LowerTorso = "STOMACH", LeftArm = "L-ARM", RightArm = "R-ARM",
    LeftHand = "L-HAND", RightHand = "R-HAND", LeftLeg = "L-LEG", RightLeg = "R-LEG", LeftFoot = "L-FOOT", RightFoot = "R-FOOT"
}
local ZoneFrames = {}
for name, z in pairs(Zones) do
    local f = Instance.new("Frame")
    f.Parent = BodyArea
    f.Position = UDim2.fromScale(z[1].X, z[1].Y)
    f.Size = UDim2.fromScale(z[2].X, z[2].Y)
    f.BackgroundColor3 = S.HUDColor
    f.BackgroundTransparency = 0.85
    f.BorderSizePixel = 0
    Instance.new("UICorner", f).CornerRadius = z[3] and UDim.new(1, 0) or UDim.new(0, 4)
    local gr = Instance.new("UIGradient", f)
    gr.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(120, 120, 120))
    gr.Rotation = 90
    local st = Instance.new("UIStroke", f)
    st.Color = S.HUDColor
    st.Transparency = 0.45
    st.Thickness = 1
    ZoneFrames[name] = {Frame = f, Stroke = st, Center = z[1] + z[2] / 2}
end

local ScanLine = Instance.new("Frame")
ScanLine.Parent = BodyArea
ScanLine.Size = UDim2.new(1, 0, 0, 3)
ScanLine.BorderSizePixel = 0
ScanLine.BackgroundColor3 = S.HUDColor
ScanLine.ZIndex = 5
local ScanGrad = Instance.new("UIGradient", ScanLine)
ScanGrad.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.2), NumberSequenceKeypoint.new(1, 1)})

local function mkRing()
    local r = Instance.new("Frame")
    r.Parent = BodyArea
    r.AnchorPoint = Vector2.new(0.5, 0.5)
    r.BackgroundTransparency = 1
    r.BorderSizePixel = 0
    r.Visible = false
    r.ZIndex = 7
    Instance.new("UICorner", r).CornerRadius = UDim.new(1, 0)
    local st = Instance.new("UIStroke", r)
    st.Color = S.HUDMarkColor
    st.Thickness = 1.5
    return r, st
end
local Ring1, Ring1Stroke = mkRing()
local Ring2, Ring2Stroke = mkRing()

local Marker = Instance.new("Frame")
Marker.Parent = BodyArea
Marker.AnchorPoint = Vector2.new(0.5, 0.5)
Marker.Size = UDim2.fromOffset(9, 9)
Marker.BackgroundColor3 = S.HUDMarkColor
Marker.BorderSizePixel = 0
Marker.Visible = false
Marker.ZIndex = 9
Instance.new("UICorner", Marker).CornerRadius = UDim.new(1, 0)
local MarkerRing = Instance.new("UIStroke", Marker)
MarkerRing.Color = S.HUDMarkColor
MarkerRing.Thickness = 2

local function SetBodyImage(id)
    id = (tostring(id or ""):gsub("%s", ""))
    if id == "" then
        BodyImage.Visible = false
        S.HUDCustomImage = false
        return
    end
    if tonumber(id) then id = "rbxassetid://" .. id end
    BodyImage.Image = id
    BodyImage.Visible = true
    S.HUDCustomImage = true
end

local function ZoneOf(part)
    local n = part.Name
    if n == "Head" then return "Head" end
    local side = n:find("Left") and "Left" or (n:find("Right") and "Right" or nil)
    if side then
        if n:find("Hand") then return side .. "Hand" end
        if n:find("Foot") then return side .. "Foot" end
        if n:find("Arm") then return side .. "Arm" end
        if n:find("Leg") then return side .. "Leg" end
    end
    if n == "LowerTorso" then return "LowerTorso" end
    return "Torso"
end

local function ApplyHUDMode()
    if S.HUDDetached or not HUDContainer then
        HUD.Parent = HUDGui
        HUD.AnchorPoint = Vector2.new(0, 0)
        HUD.Position = HUDDetachedPos
    else
        HUD.Parent = HUDContainer
        HUD.AnchorPoint = Vector2.new(0.5, 0.5)
        HUD.Position = UDim2.fromScale(0.5, 0.5)
    end
end

local hudDragging, hudDragStart, hudStartPos
HUDHeader.InputBegan:Connect(function(input)
    if S.HUDLocked or not (S.HUDDetached or not HUDContainer) then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        hudDragging = true
        hudDragStart = input.Position
        hudStartPos = HUD.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then hudDragging = false end
        end)
    end
end)
bind(UserInputService.InputChanged, function(input)
    if hudDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = (input.Position - hudDragStart) / math.max(HUDUIScale.Scale, 0.1)
        HUDDetachedPos = UDim2.new(hudStartPos.X.Scale, hudStartPos.X.Offset + d.X, hudStartPos.Y.Scale, hudStartPos.Y.Offset + d.Y)
        HUD.Position = HUDDetachedPos
    end
end)

local function MountHUD()
    for _ = 1, 40 do
        task.wait(0.25)
        local roots = {guiParent(), LocalPlayer:FindFirstChild("PlayerGui")}
        pcall(function() table.insert(roots, CoreGui) end)
        for _, root in ipairs(roots) do
            if root then
                for _, d in ipairs(root:GetDescendants()) do
                    if d:IsA("TextLabel") and not d:IsDescendantOf(HUDGui) and string.find(string.lower(d.Text), "kodhud", 1, true) then
                        local found
                        local c = d
                        for _ = 1, 8 do
                            c = c.Parent
                            if not c or not c:IsA("GuiObject") then break end
                            for _, o in ipairs(c:GetDescendants()) do
                                if o:IsA("ImageLabel") and not o:IsDescendantOf(HUDGui) and o.AbsoluteSize.Y >= 120 then
                                    found = o
                                    break
                                end
                            end
                            if found then break end
                        end
                        if found then
                            d.TextTransparency = 1
                            found.ImageTransparency = 1
                            found.ClipsDescendants = true
                            for _, o in ipairs(found:GetChildren()) do
                                if o:IsA("UIListLayout") or o:IsA("UIGridLayout") then o:Destroy() end
                            end
                            HUDContainer = found
                            ApplyHUDMode()
                            return true
                        end
                    end
                end
            end
        end
    end
    return false
end

local lastUserId
local function UpdateHUD()
    HUDGui.Enabled = S.TargetHUD
    if not S.TargetHUD then return end
    local detachedNow = S.HUDDetached or not HUDContainer
    local fit = 1
    if not detachedNow and HUDContainer then
        local s = HUD.AbsoluteSize.X / (380 * math.max(HUDUIScale.Scale, 0.01))
        if s > 0.01 then
            local cw = HUDContainer.AbsoluteSize.X / s
            local ch = HUDContainer.AbsoluteSize.Y / s
            fit = math.clamp(math.min(cw / 392, ch / 208), 0.4, 1.6)
        end
    end
    HUDUIScale.Scale = S.HUDScale * fit
    local col = S.HUDRainbow and rainbow(0.3) or S.HUDColor
    local mark = S.HUDMarkColor
    local pulse = (math.sin(tick() * 6) + 1) / 2
    local t = tick()

    HUDStroke.Color = col
    HUDHeader.TextColor3 = col
    HUDLine.BackgroundColor3 = col
    AvatarStroke.Color = col
    BodyStroke.Color = col
    ScanLine.BackgroundColor3 = col
    ScanLine.Position = UDim2.fromScale(0, (t * 0.45) % 1)
    for _, b in ipairs(Brackets) do b.BackgroundColor3 = col end
    HUDHeadR.Text = "FOV " .. S.FOVRadius .. " · " .. string.upper(S.FOVStyle)
    HUDHeadR.TextColor3 = col
    ChipZone.BackgroundColor3 = col
    ChipPart.BackgroundColor3 = col
    ChipZoneStroke.Color = col
    ChipPartStroke.Color = col
    HitFill.BackgroundColor3 = col
    HitFill.Size = UDim2.fromScale(math.clamp(S.SilentHitChance / 100, 0, 1), 1)

    local has = CurrentTarget and CurrentPart and CurrentPart.Parent
    if has then
        local char = CurrentTarget.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local mine = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        HUDName.Text = (CurrentTarget.DisplayName ~= "" and CurrentTarget.DisplayName or CurrentTarget.Name):upper()
        if root and mine then
            local dist = (root.Position - mine.Position).Magnitude
            HUDDist.Text = "DIST // " .. math.floor(dist) .. "m"
            RangeFill.BackgroundColor3 = col
            RangeFill.Size = UDim2.fromScale(math.clamp(1 - dist / math.max(S.MaxDistance, 1), 0, 1), 1)
        end
        if hum then
            local pct = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
            HPFill.Size = UDim2.fromScale(pct, 1)
            HPFill.BackgroundColor3 = Color3.fromRGB(255 * (1 - pct), 255 * pct, 60)
            HUDHp.Text = "HP // " .. math.floor(hum.Health) .. "/" .. math.floor(hum.MaxHealth)
        end
        local tool = char and char:FindFirstChildOfClass("Tool")
        HUDWeapon.Text = "WEAPON // " .. (tool and tool.Name:upper() or "NONE")
        HUDState.Text = "STATE // LOCKED"
        HUDState.TextColor3 = mark
        HUDDot.TextColor3 = mark
        HUDDot.TextTransparency = 0.5 - 0.5 * pulse
        LockBadge.Text = "LOCKED"
        LockBadge.TextColor3 = mark
        LockBadge.TextTransparency = 0.4 * (1 - pulse)
        if lastUserId ~= CurrentTarget.UserId then
            lastUserId = CurrentTarget.UserId
            local uid = lastUserId
            Avatar.Image = ""
            task.spawn(function()
                local ok, img = pcall(Players.GetUserThumbnailAsync, Players, uid, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
                if ok and lastUserId == uid then Avatar.Image = img end
            end)
        end
        local zone = ZoneOf(CurrentPart)
        ChipZone.Text = "ZONE " .. (ZoneNames[zone] or "BODY")
        ChipZone.TextColor3 = mark
        ChipPart.Text = CurrentPart.Name:upper()
        ChipPart.TextColor3 = Color3.fromRGB(230, 235, 255)
        ZoneTag.Text = "▼ " .. (ZoneNames[zone] or "BODY")
        ZoneTag.TextTransparency = 0.3 * (1 - pulse)
        for n, zf in pairs(ZoneFrames) do
            if S.HUDCustomImage then
                zf.Frame.BackgroundTransparency = 1
                zf.Stroke.Transparency = 1
            elseif n == zone then
                zf.Frame.BackgroundColor3 = mark
                zf.Frame.BackgroundTransparency = 0.15 + 0.3 * pulse
                zf.Stroke.Color = mark
                zf.Stroke.Thickness = 1 + pulse * 1.5
                zf.Stroke.Transparency = 0
            else
                zf.Frame.BackgroundColor3 = col
                zf.Frame.BackgroundTransparency = 0.85
                zf.Stroke.Color = col
                zf.Stroke.Thickness = 1
                zf.Stroke.Transparency = 0.45
            end
        end
        local zc = ZoneFrames[zone].Center
        local pos = UDim2.fromScale(zc.X, zc.Y)
        Marker.Position = pos
        Marker.BackgroundColor3 = mark
        MarkerRing.Color = mark
        MarkerRing.Thickness = 1 + pulse * 2
        Marker.Visible = true
        local p1 = (t * 0.9) % 1
        local p2 = (p1 + 0.5) % 1
        Ring1.Position = pos
        Ring1.Size = UDim2.fromOffset(10 + 34 * p1, 10 + 34 * p1)
        Ring1Stroke.Color = mark
        Ring1Stroke.Transparency = p1
        Ring1.Visible = true
        Ring2.Position = pos
        Ring2.Size = UDim2.fromOffset(10 + 34 * p2, 10 + 34 * p2)
        Ring2Stroke.Color = mark
        Ring2Stroke.Transparency = p2
        Ring2.Visible = true
    else
        lastUserId = nil
        Avatar.Image = ""
        HUDName.Text = "NO TARGET"
        HUDDist.Text = "DIST // --"
        HUDHp.Text = "HP // --"
        HUDWeapon.Text = "WEAPON // --"
        HUDState.Text = "STATE // SEARCHING"
        HUDState.TextColor3 = col
        HUDDot.TextColor3 = col
        HUDDot.TextTransparency = 0.5 * pulse
        LockBadge.Text = "NO LOCK"
        LockBadge.TextColor3 = col
        LockBadge.TextTransparency = 0.2
        ChipZone.Text = "ZONE --"
        ChipZone.TextColor3 = col
        ChipPart.Text = "PART --"
        ChipPart.TextColor3 = col
        ZoneTag.Text = ""
        HPFill.Size = UDim2.fromScale(0, 1)
        RangeFill.Size = UDim2.fromScale(0, 1)
        Marker.Visible = false
        Ring1.Visible = false
        Ring2.Visible = false
        for _, zf in pairs(ZoneFrames) do
            if S.HUDCustomImage then
                zf.Frame.BackgroundTransparency = 1
                zf.Stroke.Transparency = 1
            else
                zf.Frame.BackgroundColor3 = col
                zf.Frame.BackgroundTransparency = 0.9
                zf.Stroke.Color = col
                zf.Stroke.Thickness = 1
                zf.Stroke.Transparency = 0.6
            end
        end
    end
end

local aimHolding = false
bind(UserInputService.InputBegan, function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton2 then aimHolding = true end
end)
bind(UserInputService.InputEnded, function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton2 then aimHolding = false end
end)

bind(RunService.RenderStepped, function(dt)
    Camera = Workspace.CurrentCamera
    fpsValue = fpsValue + (1 / math.max(dt, 0.0001) - fpsValue) * 0.1

    local fovColor = S.FOVRainbow and rainbow(0.3) or S.FOVColor
    local espColor = S.ESPRainbow and rainbow(0.3) or S.ESPColor

    if S.Silent or S.Aimbot then
        CurrentTarget, CurrentPart = GetTarget()
    else
        CurrentTarget, CurrentPart = nil, nil
    end

    if S.FOVLockColor and CurrentPart and not S.FOVRainbow then fovColor = S.FOVLockedColor end

    UpdateFOV(fovColor)
    UpdateHUD()
    UpdateCrosshair()

    if PredDotObj then
        if S.PredDot and CurrentPart and S.Prediction > 0 then
            local psp, pon = Camera:WorldToViewportPoint(PredPos(CurrentPart))
            if pon then
                PredDotObj.Position = Vector2.new(psp.X, psp.Y)
                PredDotObj.Radius = 4
                PredDotObj.Filled = true
                PredDotObj.NumSides = 14
                PredDotObj.Color = Color3.fromRGB(255, 200, 0)
                PredDotObj.Transparency = 1
                PredDotObj.Visible = true
            else
                PredDotObj.Visible = false
            end
        else
            PredDotObj.Visible = false
        end
    end

    if TargetLineObj then
        if S.TargetLine and CurrentPart and (S.Silent or S.Aimbot) then
            local sp, on = Camera:WorldToViewportPoint(CurrentPart.Position)
            if on then
                TargetLineObj.From = GetCenter()
                TargetLineObj.To = Vector2.new(sp.X, sp.Y)
                TargetLineObj.Color = fovColor
                TargetLineObj.Thickness = 1.5
                TargetLineObj.Visible = true
            else TargetLineObj.Visible = false end
        else
            TargetLineObj.Visible = false
        end
    end

    if S.Aimbot and CurrentPart then
        local active = true
        if S.AimHold and not UserInputService.TouchEnabled then active = aimHolding end
        if active then
            local goal = CFrame.new(Camera.CFrame.Position, PredPos(CurrentPart))
            Camera.CFrame = Camera.CFrame:Lerp(goal, math.clamp(S.AimSmooth / 100, 0.02, 1))
        end
    end

    if hasDrawing then
        UpdateESP(espColor)
        UpdateRadar(espColor)
    end
end)

local hitboxThread = task.spawn(function()
    while task.wait(0.1) do
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                local hb = plr.Character:FindFirstChild("HeadHitbox")
                if hb then
                    if S.Hitbox then
                        if not originalHitbox[hb] then originalHitbox[hb] = hb.Size end
                        hb.Massless = true hb.CanCollide = false hb.CanTouch = false
                        hb.Size = originalHitbox[hb] * S.HitboxSize
                        hb.Transparency = 0.5
                    elseif originalHitbox[hb] then
                        hb.Size = originalHitbox[hb] hb.Transparency = 1 hb.CanCollide = true hb.CanTouch = true hb.Massless = false
                        originalHitbox[hb] = nil
                    end
                end
            end
        end
    end
end)

local function SetSpectate(on)
    spectating = on
    local char = LocalPlayer.Character
    if on and S.SelPlayer then
        local target = Players:FindFirstChild(S.SelPlayer)
        local hum = target and target.Character and target.Character:FindFirstChildOfClass("Humanoid")
        if hum then Camera.CameraSubject = hum end
    else
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then Camera.CameraSubject = hum end
    end
end

local function TeleportToPlayer(name)
    local target = name and Players:FindFirstChild(name)
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local thrp = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
    if hrp and thrp then hrp.CFrame = thrp.CFrame * CFrame.new(0, 0, 3) end
end

local function NearestEnemy()
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    local best, bd = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and IsAlive(p.Character) and IsEnemy(p, S.TeamCheck) then
            local r = p.Character:FindFirstChild("HumanoidRootPart")
            if r then
                local d = (r.Position - hrp.Position).Magnitude
                if d < bd then best, bd = p, d end
            end
        end
    end
    return best
end

local Window = KodUI:Window({
    Name = "KOD HUB • HOOD RIVALS",
    Subtitle = "by KING",
    Icon = "swords",
    Theme = "Cyberpunk",
    Keybind = Enum.KeyCode.RightControl,
    Folder = "KodHubHoodRivals",
    Search = true,
    Loading = false
})
warn("KOD HUB: ventana creada")

pcall(function() Window:FloatingButton({}) end)

local function Safe(tab)
    if not tab then return setmetatable({}, {__index = function() return function() end end}) end
    return setmetatable({}, {__index = function(_, k)
        local f = tab[k]
        if type(f) ~= "function" then return f end
        return function(_, ...)
            local ok, r = pcall(f, tab, ...)
            if ok then return r end
            warn("[KOD HUB] " .. tostring(k) .. ": " .. tostring(r))
            return nil
        end
    end})
end

local TargetTab = Safe(select(2, pcall(function() return Window:Tab({Name = "Target", Icon = "target"}) end)))
local AimTab = Safe(select(2, pcall(function() return Window:Tab({Name = "Aim", Icon = "crosshair"}) end)))
local FOVTab = Safe(select(2, pcall(function() return Window:Tab({Name = "FOV", Icon = "scan"}) end)))
local ESPTab = Safe(select(2, pcall(function() return Window:Tab({Name = "ESP", Icon = "eye"}) end)))
local VisualsTab = Safe(select(2, pcall(function() return Window:Tab({Name = "Visuals", Icon = "sparkles"}) end)))
local PlayerTab = Safe(select(2, pcall(function() return Window:Tab({Name = "Player", Icon = "user"}) end)))
local Credits = Safe(select(2, pcall(function() return Window:Tab({Name = "Credits", Icon = "heart"}) end)))

TargetTab:Section("Live Target")
pcall(function() TargetTab:Image({Name = "__KODHUD__", Image = "rbxassetid://0", Height = 205}) end)
task.spawn(function()
    local ok = MountHUD()
    if not ok then
        S.HUDDetached = true
        ApplyHUDMode()
    end
end)
TargetTab:Toggle({Name = "Target HUD", Flag = "TargetHUD", Default = S.TargetHUD, Callback = function(v) S.TargetHUD = v end})

TargetTab:Section("HUD Settings")
TargetTab:Toggle({Name = "Detach HUD (floating / movable)", Flag = "HUDDetached", Default = S.HUDDetached, Callback = function(v) S.HUDDetached = v ApplyHUDMode() end})
TargetTab:Toggle({Name = "Lock Floating Position", Flag = "HUDLocked", Default = S.HUDLocked, Callback = function(v) S.HUDLocked = v end})
TargetTab:Slider({Name = "HUD Scale", Flag = "HUDScale", Min = 50, Max = 200, Step = 5, Suffix = "%", Default = 100, Callback = function(v) S.HUDScale = v / 100 end})
TargetTab:ColorPicker({Name = "HUD Color", Flag = "HUDColor", Default = S.HUDColor, Callback = function(c) S.HUDColor = c end})
TargetTab:ColorPicker({Name = "Target Mark Color", Flag = "HUDMarkColor", Default = S.HUDMarkColor, Callback = function(c) S.HUDMarkColor = c end})
TargetTab:Toggle({Name = "Rainbow HUD", Flag = "HUDRainbow", Default = S.HUDRainbow, Callback = function(v) S.HUDRainbow = v end})
TargetTab:Input({Name = "Custom Body Image ID", Placeholder = "rbxassetid://...", Default = "", Callback = function(t) SetBodyImage(t) end})
TargetTab:Button({Name = "Reset Floating HUD Position", Callback = function() HUDDetachedPos = HUDDefaultPos if S.HUDDetached or not HUDContainer then HUD.Position = HUDDetachedPos end end})

TargetTab:Section("Target Selection")
TargetTab:Dropdown({Name = "Target Priority", Flag = "Priority", Options = {"Closest To Crosshair", "Closest Distance", "Lowest Health"}, Default = S.Priority, Callback = function(v) S.Priority = v end})
TargetTab:Toggle({Name = "Wall Check", Flag = "WallCheck", Default = S.WallCheck, Callback = function(v) S.WallCheck = v end})
TargetTab:Toggle({Name = "Team Check", Flag = "TeamCheck", Default = S.TeamCheck, Callback = function(v) S.TeamCheck = v end})
TargetTab:Toggle({Name = "Alive Check", Flag = "AliveCheck", Default = S.AliveCheck, Callback = function(v) S.AliveCheck = v end})
TargetTab:Slider({Name = "Max Distance", Flag = "MaxDistance", Min = 50, Max = 5000, Step = 50, Suffix = "m", Default = S.MaxDistance, Callback = function(v) S.MaxDistance = v end})

AimTab:Section("Silent Aim")
AimTab:Toggle({Name = "Silent Aim", Flag = "SilentAim", Default = S.Silent, Callback = function(v) S.Silent = v end})
AimTab:Dropdown({Name = "Hit Part", Flag = "HitPart", Options = {"Head", "Torso", "HumanoidRootPart", "LowerTorso", "Closest Part", "Random"}, Default = S.HitPart, Callback = function(v) S.HitPart = v end})
AimTab:Slider({Name = "Hit Chance", Flag = "HitChance", Min = 1, Max = 100, Step = 1, Suffix = "%", Default = S.SilentHitChance, Callback = function(v) S.SilentHitChance = v end})
AimTab:Toggle({Name = "Wallbang (shoot through walls)", Flag = "Wallbang", Default = S.Wallbang, Callback = function(v) S.Wallbang = v end})
AimTab:Dropdown({Name = "Wallbang Mode", Flag = "WallbangMode", Options = {"Bullet TP", "All Walls", "Glass / Transparent"}, Default = S.WallbangMode, Callback = function(v) S.WallbangMode = type(v) == "table" and v[1] or v end})
AimTab:Slider({Name = "Prediction", Flag = "Prediction", Min = 0, Max = 30, Step = 1, Default = 0, Callback = function(v) S.Prediction = v / 100 end})

AimTab:Section("Aimbot")
AimTab:Toggle({Name = "Aimbot", Flag = "Aimbot", Default = S.Aimbot, Callback = function(v) S.Aimbot = v end})
AimTab:Slider({Name = "Aimbot Smoothness", Flag = "AimSmooth", Min = 1, Max = 100, Step = 1, Default = S.AimSmooth, Callback = function(v) S.AimSmooth = v end})
AimTab:Toggle({Name = "Hold Right Click (PC)", Flag = "AimHold", Default = S.AimHold, Callback = function(v) S.AimHold = v end})
AimTab:Toggle({Name = "Sticky Target", Flag = "AimSticky", Default = S.AimSticky, Callback = function(v) S.AimSticky = v end})

AimTab:Section("Indicators")
AimTab:Toggle({Name = "Target Line", Flag = "TargetLine", Default = S.TargetLine, Callback = function(v) S.TargetLine = v end})
AimTab:Toggle({Name = "Prediction Dot", Flag = "PredDot", Default = S.PredDot, Callback = function(v) S.PredDot = v end})
AimTab:Toggle({Name = "Highlight Locked Target (ESP)", Flag = "ESPTargetHighlight", Default = S.ESPTargetHighlight, Callback = function(v) S.ESPTargetHighlight = v end})
AimTab:ColorPicker({Name = "Locked Target Color", Flag = "ESPTargetColor", Default = S.ESPTargetColor, Callback = function(c) S.ESPTargetColor = c end})

AimTab:Section("Keybinds (PC)")
AimTab:Keybind({Name = "Toggle Silent Aim", Default = Enum.KeyCode.E, Callback = function()
    S.Silent = not S.Silent
    Window:Notify({Title = "Silent Aim", Content = S.Silent and "Enabled" or "Disabled", Type = S.Silent and "Success" or "Warning", Duration = 2})
end})
AimTab:Keybind({Name = "Toggle Aimbot", Default = Enum.KeyCode.Q, Callback = function()
    S.Aimbot = not S.Aimbot
    Window:Notify({Title = "Aimbot", Content = S.Aimbot and "Enabled" or "Disabled", Type = S.Aimbot and "Success" or "Warning", Duration = 2})
end})
AimTab:Keybind({Name = "Toggle ESP", Default = Enum.KeyCode.V, Callback = function()
    S.ESP = not S.ESP
    Window:Notify({Title = "ESP", Content = S.ESP and "Enabled" or "Disabled", Type = S.ESP and "Success" or "Warning", Duration = 2})
end})

FOVTab:Section("Display")
FOVTab:Toggle({Name = "Show FOV", Flag = "FOVShow", Default = S.FOVShow, Callback = function(v) S.FOVShow = v end})
FOVTab:Dropdown({Name = "FOV Style", Flag = "FOVStyle", Options = {"Circle", "Dot", "Pulse", "Dual Ring", "Dashed Circle", "Rainbow Ring", "Radar Sweep", "Orbit Dots", "Brackets", "Reticle", "Double Hex", "Wave Ring", "Heartbeat", "Atom", "Spiral", "Loading Arc", "Triple Ring", "Gear", "Sniper Scope", "Flower", "Compass", "Tech Ring", "Bullseye", "Scanner", "Quad Arc", "Lock Ring", "Nested Squares", "Square", "Diamond", "Triangle", "Pentagon", "Hexagon", "Octagon", "Star", "Crosshair"}, Default = S.FOVStyle, Callback = function(v) S.FOVStyle = v end})
FOVTab:Dropdown({Name = "FOV Mode", Flag = "FOVMode", Options = {"Mobile", "PC"}, Default = S.FOVMode, Callback = function(v) S.FOVMode = v end})
FOVTab:Slider({Name = "FOV Size", Flag = "FOVSize", Min = 30, Max = 800, Step = 1, Suffix = " px", Default = S.FOVRadius, Callback = function(v) S.FOVRadius = v end})

FOVTab:Section("Position")
FOVTab:Slider({Name = "FOV Offset X", Flag = "FOVOffsetX", Min = -300, Max = 300, Step = 1, Suffix = " px", Default = 0, Callback = function(v) S.FOVOffsetX = v end})
FOVTab:Slider({Name = "FOV Offset Y", Flag = "FOVOffsetY", Min = -300, Max = 300, Step = 1, Suffix = " px", Default = 0, Callback = function(v) S.FOVOffsetY = v end})

FOVTab:Section("Appearance")
FOVTab:Slider({Name = "FOV Thickness", Flag = "FOVThick", Min = 1, Max = 6, Step = 1, Default = S.FOVThickness, Callback = function(v) S.FOVThickness = v end})
FOVTab:Slider({Name = "FOV Transparency", Flag = "FOVTrans", Min = 10, Max = 100, Step = 5, Suffix = "%", Default = 100, Callback = function(v) S.FOVTransparency = v / 100 end})
FOVTab:Toggle({Name = "FOV Filled (Circle)", Flag = "FOVFilled", Default = S.FOVFilled, Callback = function(v) S.FOVFilled = v end})
FOVTab:ColorPicker({Name = "FOV Color", Flag = "FOVColor", Default = S.FOVColor, Callback = function(c) S.FOVColor = c end})
FOVTab:Toggle({Name = "FOV Rainbow", Flag = "FOVRainbow", Default = S.FOVRainbow, Callback = function(v) S.FOVRainbow = v end})
FOVTab:Toggle({Name = "Change Color When Locked", Flag = "FOVLockColor", Default = S.FOVLockColor, Callback = function(v) S.FOVLockColor = v end})
FOVTab:ColorPicker({Name = "Locked Color", Flag = "FOVLockedColor", Default = S.FOVLockedColor, Callback = function(c) S.FOVLockedColor = c end})

FOVTab:Toggle({Name = "Two-Color Gradient", Flag = "FOVGradient", Default = S.FOVGradient, Callback = function(v) S.FOVGradient = v end})
FOVTab:ColorPicker({Name = "Second Color", Flag = "FOVColor2", Default = S.FOVColor2, Callback = function(c) S.FOVColor2 = c end})
FOVTab:Toggle({Name = "Glow (circle styles)", Flag = "FOVGlow", Default = S.FOVGlow, Callback = function(v) S.FOVGlow = v end})

FOVTab:Section("Animation")
FOVTab:Slider({Name = "Animation Speed", Flag = "FOVAnim", Min = 1, Max = 50, Step = 1, Default = 10, Callback = function(v) S.FOVAnim = v / 10 end})
FOVTab:Toggle({Name = "FOV Spin", Flag = "FOVSpin", Default = S.FOVSpin, Callback = function(v) S.FOVSpin = v end})
FOVTab:Slider({Name = "Spin Speed", Flag = "FOVSpinSpeed", Min = 1, Max = 20, Step = 1, Default = S.FOVSpinSpeed, Callback = function(v) S.FOVSpinSpeed = v end})

FOVTab:Section("Info")
FOVTab:Toggle({Name = "Label Under FOV (target name / distance)", Flag = "FOVLabel", Default = S.FOVLabel, Callback = function(v) S.FOVLabel = v end})

ESPTab:Section("Master")
ESPTab:Toggle({Name = "Enable ESP", Flag = "ESP", Default = S.ESP, Callback = function(v) S.ESP = v end})
ESPTab:Toggle({Name = "ESP Team Check", Flag = "ESPTeamCheck", Default = S.ESPTeamCheck, Callback = function(v) S.ESPTeamCheck = v end})
ESPTab:Slider({Name = "ESP Max Distance", Flag = "ESPMaxDist", Min = 50, Max = 5000, Step = 50, Suffix = "m", Default = S.ESPMaxDist, Callback = function(v) S.ESPMaxDist = v end})
ESPTab:Slider({Name = "Text Size", Flag = "ESPTextSize", Min = 10, Max = 24, Step = 1, Default = S.ESPTextSize, Callback = function(v) S.ESPTextSize = v end})
ESPTab:Toggle({Name = "Fade With Distance", Flag = "ESPFade", Default = S.ESPFade, Callback = function(v) S.ESPFade = v end})
ESPTab:Dropdown({Name = "Text Font", Flag = "ESPFontName", Options = {"UI", "System", "Plex", "Monospace"}, Default = "Plex", Callback = function(v) S.ESPFont = ({UI = 0, System = 1, Plex = 2, Monospace = 3})[v] or 2 end})
ESPTab:Toggle({Name = "Dim Outside FOV", Flag = "ESPFOVDim", Default = S.ESPFOVDim, Callback = function(v) S.ESPFOVDim = v end})

ESPTab:Section("Boxes")
ESPTab:Toggle({Name = "Box ESP", Flag = "Box", Default = S.Box, Callback = function(v) S.Box = v end})
ESPTab:Dropdown({Name = "Box Style", Flag = "BoxStyle", Options = {"Corner", "Full", "Filled", "3D"}, Default = S.BoxStyle, Callback = function(v) S.BoxStyle = v end})
ESPTab:Slider({Name = "Box Thickness", Flag = "BoxThick", Min = 1, Max = 5, Step = 1, Default = 2, Callback = function(v) S.BoxThick = v end})
ESPTab:Toggle({Name = "Box Glow", Flag = "BoxGlow", Default = S.BoxGlow, Callback = function(v) S.BoxGlow = v end})
ESPTab:Toggle({Name = "Box Outline (Full / Filled)", Flag = "BoxOutline", Default = S.BoxOutline, Callback = function(v) S.BoxOutline = v end})
ESPTab:Slider({Name = "Fill Opacity (Filled)", Flag = "BoxFillOpacity", Min = 5, Max = 80, Step = 1, Suffix = "%", Default = 22, Callback = function(v) S.BoxFillOpacity = v / 100 end})
ESPTab:Slider({Name = "Corner Length (Corner)", Flag = "CornerLen", Min = 10, Max = 50, Step = 1, Suffix = "%", Default = 25, Callback = function(v) S.CornerLen = v / 100 end})

ESPTab:Section("Body")
ESPTab:Toggle({Name = "Skeleton ESP", Flag = "Skeleton", Default = S.Skeleton, Callback = function(v) S.Skeleton = v end})
ESPTab:Slider({Name = "Skeleton Thickness", Flag = "SkelThick", Min = 1, Max = 5, Step = 1, Default = 2, Callback = function(v) S.SkelThick = v end})
ESPTab:Toggle({Name = "Head Dot", Flag = "HeadDot", Default = S.HeadDot, Callback = function(v) S.HeadDot = v end})
ESPTab:Toggle({Name = "Look Direction Line", Flag = "LookLine", Default = S.LookLine, Callback = function(v) S.LookLine = v end})
ESPTab:Slider({Name = "Look Line Length", Flag = "LookLength", Min = 2, Max = 40, Step = 1, Default = S.LookLength, Callback = function(v) S.LookLength = v end})

ESPTab:Section("Health & Info")
ESPTab:Toggle({Name = "Health Bar", Flag = "Health", Default = S.Health, Callback = function(v) S.Health = v end})
ESPTab:Dropdown({Name = "Health Bar Side", Flag = "HealthSide", Options = {"Left", "Right"}, Default = S.HealthSide, Callback = function(v) S.HealthSide = v end})
ESPTab:Toggle({Name = "Health Text", Flag = "HealthText", Default = S.HealthText, Callback = function(v) S.HealthText = v end})
ESPTab:Toggle({Name = "Name ESP", Flag = "Name", Default = S.Name, Callback = function(v) S.Name = v end})
ESPTab:Dropdown({Name = "Name Style", Flag = "NameStyle", Options = {"Display Name", "Username", "Both"}, Default = S.NameStyle, Callback = function(v) S.NameStyle = v end})
ESPTab:Toggle({Name = "Name Background", Flag = "NameBg", Default = S.NameBg, Callback = function(v) S.NameBg = v end})
ESPTab:Toggle({Name = "Distance ESP", Flag = "Distance", Default = S.Distance, Callback = function(v) S.Distance = v end})
ESPTab:Toggle({Name = "Weapon ESP", Flag = "Weapon", Default = S.Weapon, Callback = function(v) S.Weapon = v end})
ESPTab:Toggle({Name = "Team Name", Flag = "TeamName", Default = S.TeamName, Callback = function(v) S.TeamName = v end})
ESPTab:Toggle({Name = "Visibility Text", Flag = "VisText", Default = S.VisText, Callback = function(v) S.VisText = v end})
ESPTab:Toggle({Name = "Velocity Text", Flag = "VelText", Default = S.VelText, Callback = function(v) S.VelText = v end})
ESPTab:Toggle({Name = "Status Flags (LOCKED / LOW HP / AIR / UNARMED)", Flag = "Flags", Default = S.Flags, Callback = function(v) S.Flags = v end})

ESPTab:Section("Tracers & Arrows")
ESPTab:Toggle({Name = "Tracker Line", Flag = "Tracker", Default = S.Tracker, Callback = function(v) S.Tracker = v end})
ESPTab:Dropdown({Name = "Tracker Origin", Flag = "TrackerOrigin", Options = {"Bottom", "Center", "Top", "Mouse"}, Default = S.TrackerOrigin, Callback = function(v) S.TrackerOrigin = v end})
ESPTab:Dropdown({Name = "Tracker Target", Flag = "TrackerTarget", Options = {"Feet", "Torso", "Head"}, Default = S.TrackerTarget, Callback = function(v) S.TrackerTarget = v end})
ESPTab:Toggle({Name = "Off-Screen Arrows", Flag = "Arrows", Default = S.Arrows, Callback = function(v) S.Arrows = v end})
ESPTab:Slider({Name = "Arrow Radius", Flag = "ArrowRadius", Min = 60, Max = 500, Step = 5, Default = S.ArrowRadius, Callback = function(v) S.ArrowRadius = v end})
ESPTab:Slider({Name = "Arrow Size", Flag = "ArrowSize", Min = 6, Max = 40, Step = 1, Default = S.ArrowSize, Callback = function(v) S.ArrowSize = v end})

ESPTab:Section("Colors")
ESPTab:ColorPicker({Name = "ESP Color", Flag = "ESPColor", Default = S.ESPColor, Callback = function(c) S.ESPColor = c end})
ESPTab:ColorPicker({Name = "Visible Color", Flag = "ESPVisColor", Default = S.ESPVisibleColor, Callback = function(c) S.ESPVisibleColor = c end})
ESPTab:Toggle({Name = "Visible / Hidden Colors", Flag = "ESPVisCheck", Default = S.ESPVisCheck, Callback = function(v) S.ESPVisCheck = v end})
ESPTab:Toggle({Name = "Team Colors", Flag = "ESPTeamColor", Default = S.ESPTeamColor, Callback = function(v) S.ESPTeamColor = v end})
ESPTab:Toggle({Name = "Rainbow ESP", Flag = "ESPRainbow", Default = S.ESPRainbow, Callback = function(v) S.ESPRainbow = v end})

VisualsTab:Section("Chams")
VisualsTab:Toggle({Name = "Chams (Highlight)", Flag = "Chams", Default = S.Chams, Callback = function(v) S.Chams = v end})
VisualsTab:Slider({Name = "Fill Transparency", Flag = "ChamsFill", Min = 0, Max = 100, Step = 5, Suffix = "%", Default = 50, Callback = function(v) S.ChamsFill = v / 100 end})
VisualsTab:ColorPicker({Name = "Fill Color", Flag = "ChamsFillColor", Default = S.ChamsFillColor, Callback = function(c) S.ChamsFillColor = c end})
VisualsTab:ColorPicker({Name = "Outline Color", Flag = "ChamsOutlineColor", Default = S.ChamsOutlineColor, Callback = function(c) S.ChamsOutlineColor = c end})
VisualsTab:Toggle({Name = "Through Walls", Flag = "ChamsThrough", Default = S.ChamsThrough, Callback = function(v) S.ChamsThrough = v end})
VisualsTab:Toggle({Name = "Pulse Animation", Flag = "ChamsPulse", Default = S.ChamsPulse, Callback = function(v) S.ChamsPulse = v end})

VisualsTab:Section("Radar")
VisualsTab:Toggle({Name = "2D Radar", Flag = "Radar", Default = S.Radar, Callback = function(v) S.Radar = v end})
VisualsTab:Slider({Name = "Radar Size", Flag = "RadarSize", Min = 40, Max = 200, Step = 5, Default = S.RadarSize, Callback = function(v) S.RadarSize = v end})
VisualsTab:Slider({Name = "Radar Range", Flag = "RadarRange", Min = 50, Max = 1000, Step = 10, Suffix = "m", Default = S.RadarRange, Callback = function(v) S.RadarRange = v end})
VisualsTab:Slider({Name = "Radar X", Flag = "RadarX", Min = 60, Max = 1400, Step = 5, Default = S.RadarX, Callback = function(v) S.RadarX = v end})
VisualsTab:Slider({Name = "Radar Y", Flag = "RadarY", Min = 60, Max = 900, Step = 5, Default = S.RadarY, Callback = function(v) S.RadarY = v end})
VisualsTab:ColorPicker({Name = "Radar Color", Flag = "RadarColor", Default = S.RadarColor, Callback = function(c) S.RadarColor = c end})
VisualsTab:Toggle({Name = "Rotate With Camera", Flag = "RadarRotate", Default = S.RadarRotate, Callback = function(v) S.RadarRotate = v end})
VisualsTab:Toggle({Name = "View Cone", Flag = "RadarCone", Default = S.RadarCone, Callback = function(v) S.RadarCone = v end})

VisualsTab:Section("Custom Crosshair")
VisualsTab:Toggle({Name = "Custom Crosshair", Flag = "CH", Default = S.CH, Callback = function(v) S.CH = v end})
VisualsTab:Dropdown({Name = "Crosshair Style", Flag = "CHStyle", Options = {"Cross", "X", "Spinner", "Diamond", "Circle", "Dot Only"}, Default = S.CHStyle, Callback = function(v) S.CHStyle = v end})
VisualsTab:Slider({Name = "Crosshair Size", Flag = "CHSize", Min = 3, Max = 40, Step = 1, Default = S.CHSize, Callback = function(v) S.CHSize = v end})
VisualsTab:Slider({Name = "Crosshair Gap", Flag = "CHGap", Min = 0, Max = 20, Step = 1, Default = S.CHGap, Callback = function(v) S.CHGap = v end})
VisualsTab:Slider({Name = "Crosshair Thickness", Flag = "CHThick", Min = 1, Max = 5, Step = 1, Default = 2, Callback = function(v) S.CHThick = v end})
VisualsTab:Toggle({Name = "Center Dot", Flag = "CHDot", Default = S.CHDot, Callback = function(v) S.CHDot = v end})
VisualsTab:Toggle({Name = "Spin", Flag = "CHSpin", Default = S.CHSpin, Callback = function(v) S.CHSpin = v end})
VisualsTab:Toggle({Name = "Rainbow", Flag = "CHRainbow", Default = S.CHRainbow, Callback = function(v) S.CHRainbow = v end})
VisualsTab:ColorPicker({Name = "Crosshair Color", Flag = "CHColor", Default = S.CHColor, Callback = function(c) S.CHColor = c end})

PlayerTab:Section("Auto TP")
local ATP = {On = false, Delay = 1, Dist = 4, Side = "Behind", Last = 0}
PlayerTab:Toggle({Name = "Auto TP Nearest Player", Flag = "AutoTP", Default = false, Callback = function(v) ATP.On = v end})
PlayerTab:Dropdown({Name = "Auto TP Position", Flag = "AutoTPSide", Options = {"Behind", "Front", "Above", "On Top"}, Default = "Behind", Callback = function(v) ATP.Side = type(v) == "table" and v[1] or v end})
PlayerTab:Slider({Name = "Auto TP Delay (x0.1s)", Flag = "AutoTPDelay", Min = 1, Max = 50, Step = 1, Default = 10, Callback = function(v) ATP.Delay = v / 10 end})
PlayerTab:Slider({Name = "Auto TP Distance", Flag = "AutoTPDist", Min = 0, Max = 20, Step = 1, Default = 4, Callback = function(v) ATP.Dist = v end})
table.insert(connections, RunService.Heartbeat:Connect(function()
    if not ATP.On or tick() - ATP.Last < ATP.Delay then return end
    local myChar = LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot or not IsAlive(myChar) then return end
    local best, bestD
    for _, plr in ipairs(Players:GetPlayers()) do
        local ch = plr.Character
        local r = ch and ch:FindFirstChild("HumanoidRootPart")
        if plr ~= LocalPlayer and r and IsAlive(ch) and IsEnemy(plr, S.TeamCheck) then
            local d = (r.Position - myRoot.Position).Magnitude
            if not bestD or d < bestD then best, bestD = r, d end
        end
    end
    if not best then return end
    ATP.Last = tick()
    local cf = best.CFrame
    local pos
    if ATP.Side == "Front" then pos = cf.Position + cf.LookVector * ATP.Dist
    elseif ATP.Side == "Above" then pos = cf.Position + Vector3.new(0, ATP.Dist + 3, 0)
    elseif ATP.Side == "On Top" then pos = cf.Position + Vector3.new(0, 3, 0)
    else pos = cf.Position - cf.LookVector * ATP.Dist end
    myRoot.CFrame = CFrame.lookAt(pos, best.Position)
end))

PlayerTab:Section("Movement")
PlayerTab:Toggle({Name = "Speed Hack (WalkSpeed)", Flag = "Speed", Default = S.Speed, Callback = function(v)
    S.Speed = v
    if not v then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16 end
    end
end})
PlayerTab:Slider({Name = "Speed Value", Flag = "SpeedValue", Min = 16, Max = 120, Step = 1, Default = S.SpeedValue, Callback = function(v) S.SpeedValue = v end})
PlayerTab:Toggle({Name = "CFrame Speed", Flag = "CFSpeed", Default = S.CFSpeed, Callback = function(v) S.CFSpeed = v end})
PlayerTab:Slider({Name = "CFrame Speed Value", Flag = "CFSpeedValue", Min = 10, Max = 200, Step = 1, Default = S.CFSpeedValue, Callback = function(v) S.CFSpeedValue = v end})
PlayerTab:Toggle({Name = "Jump Power", Flag = "JumpOn", Default = S.JumpOn, Callback = function(v)
    S.JumpOn = v
    if not v then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.JumpPower = 50 end
    end
end})
PlayerTab:Slider({Name = "Jump Value", Flag = "JumpValue", Min = 50, Max = 300, Step = 1, Default = S.JumpValue, Callback = function(v) S.JumpValue = v end})
PlayerTab:Toggle({Name = "Infinite Jump", Flag = "InfJump", Default = S.InfJump, Callback = function(v) S.InfJump = v end})
PlayerTab:Toggle({Name = "Bunny Hop", Flag = "Bhop", Default = S.Bhop, Callback = function(v) S.Bhop = v end})
PlayerTab:Toggle({Name = "No Clip", Flag = "NoClip", Default = S.NoClip, Callback = function(v) S.NoClip = v end})

PlayerTab:Section("Fly & Gravity")
PlayerTab:Toggle({Name = "Fly", Flag = "Fly", Default = S.Fly, Callback = function(v)
    S.Fly = v
    if not v then
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then hrp.AssemblyLinearVelocity = Vector3.zero end
    end
end})
PlayerTab:Slider({Name = "Fly Speed", Flag = "FlySpeed", Min = 10, Max = 250, Step = 1, Default = S.FlySpeed, Callback = function(v) S.FlySpeed = v end})
PlayerTab:Toggle({Name = "Custom Gravity", Flag = "GravityOn", Default = S.GravityOn, Callback = function(v)
    S.GravityOn = v
    if not v then Workspace.Gravity = origGravity end
end})
PlayerTab:Slider({Name = "Gravity", Flag = "GravityValue", Min = 0, Max = 400, Step = 1, Default = S.GravityValue, Callback = function(v) S.GravityValue = v end})

PlayerTab:Section("Combat Mods")
PlayerTab:Toggle({Name = "Spinbot", Flag = "Spin", Default = S.Spin, Callback = function(v) S.Spin = v end})
PlayerTab:Slider({Name = "Spin Speed", Flag = "SpinSpeed", Min = 1, Max = 65, Step = 1, Default = S.SpinSpeed, Callback = function(v) S.SpinSpeed = v end})
PlayerTab:Toggle({Name = "Hitbox Expander", Flag = "Hitbox", Default = S.Hitbox, Callback = function(v) S.Hitbox = v end})
PlayerTab:Slider({Name = "Hitbox Size", Flag = "HitboxSize", Min = 1, Max = 30, Step = 1, Default = S.HitboxSize, Callback = function(v) S.HitboxSize = v end})

PlayerTab:Section("Camera")
PlayerTab:Toggle({Name = "Camera FOV", Flag = "CamFOVOn", Default = S.CamFOVOn, Callback = function(v)
    S.CamFOVOn = v
    if not v then Camera.FieldOfView = origCamFOV end
end})
PlayerTab:Slider({Name = "Camera FOV Value", Flag = "CamFOV", Min = 40, Max = 120, Step = 1, Default = S.CamFOV, Callback = function(v) S.CamFOV = v end})

PlayerTab:Section("Players")
PlayerTab:PlayerDropdown({Name = "Select Player", IncludeSelf = false, DisplayNames = false, Callback = function(name) S.SelPlayer = name end})
PlayerTab:Button({Name = "Teleport To Player", Callback = function() TeleportToPlayer(S.SelPlayer) end})
PlayerTab:Button({Name = "Teleport To Nearest Enemy", Callback = function()
    local p = NearestEnemy()
    if p then TeleportToPlayer(p.Name) end
end})
PlayerTab:Toggle({Name = "Spectate Player", Flag = "Spectate", Default = false, Callback = function(v) SetSpectate(v) end})

PlayerTab:Section("World")
PlayerTab:Toggle({Name = "Full Bright", Flag = "FullBright", Default = false, Callback = function(v)
    if v then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.GlobalShadows = false
        Lighting.Ambient = Color3.fromRGB(180, 180, 180)
    else
        Lighting.Brightness = LightOrig.Brightness
        Lighting.GlobalShadows = LightOrig.GlobalShadows
        Lighting.Ambient = LightOrig.Ambient
    end
end})
PlayerTab:Toggle({Name = "No Fog", Flag = "NoFog", Default = false, Callback = function(v)
    Lighting.FogEnd = v and 1e6 or LightOrig.FogEnd
    for _, o in ipairs(Lighting:GetChildren()) do
        if o:IsA("Atmosphere") then o.Density = v and 0 or 0.3 end
    end
end})
PlayerTab:Toggle({Name = "Custom Time Of Day", Flag = "TimeOn", Default = S.TimeOn, Callback = function(v)
    S.TimeOn = v
    if not v then Lighting.ClockTime = LightOrig.ClockTime end
end})
PlayerTab:Slider({Name = "Time Of Day", Flag = "TimeValue", Min = 0, Max = 24, Step = 1, Default = S.TimeValue, Callback = function(v) S.TimeValue = v end})
PlayerTab:Button({Name = "FPS Boost", Desc = "Lower graphics", Callback = function()
    pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
    Lighting.GlobalShadows = false
    for _, o in ipairs(Workspace:GetDescendants()) do
        if o:IsA("BasePart") then o.Material = Enum.Material.SmoothPlastic o.Reflectance = 0
        elseif o:IsA("ParticleEmitter") or o:IsA("Trail") then o.Enabled = false end
    end
end})

PlayerTab:Section("Utility")
PlayerTab:Toggle({Name = "Anti AFK", Flag = "AntiAFK", Default = S.AntiAFK, Callback = function(v) S.AntiAFK = v end})
PlayerTab:Button({Name = "Reset Character", Callback = function()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.Health = 0 end
end})
PlayerTab:Button({Name = "Rejoin Server", Callback = function()
    TeleportService:Teleport(game.PlaceId, LocalPlayer)
end})
PlayerTab:Label({Name = "Ping", Update = function()
    local ok, v = pcall(function() return StatsService.Network.ServerStatsItem["Data Ping"]:GetValueString() end)
    return "Ping: " .. (ok and v or "N/A")
end, UpdateRate = 1})
pcall(function()
    PlayerTab:Graph({Name = "FPS", Max = 144, Suffix = " fps", Points = 30, Height = 70, UpdateRate = 0.5, Update = function() return fpsValue end})
end)

Credits:Paragraph({
    Name = "KOD HUB • HOOD RIVALS",
    Desc = "MADE BY KING\nSCRIPT SUPPORT MORE THAN 31+ GAMES JOIN MY DISCORD\nhttps://discord.gg/PMd6fwr5CQ",
    Copyable = true,
    Icon = "heart"
})
Credits:Button({Name = "JOIN MY DISCORD", Desc = "Copy invite link", Style = "Primary", Callback = function()
    if setclipboard then setclipboard("https://discord.gg/PMd6fwr5CQ") end
    Window:Notify({Title = "Discord", Content = "Invite link copied", Type = "Success", Duration = 4})
end})
Credits:Button({Name = "Unload Hub", Desc = "Remove everything", Callback = function()
    Window:Destroy()
end})

Window:SettingsTab()

local function cleanup()
    pcall(function() HUDGui:Destroy() end)
    for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
    pcall(function() task.cancel(hitboxThread) end)
    for plr in pairs(espCache) do pcall(RemoveESP, plr) end
    local list = {FOVCircle, FOVCircle2, FOVGlowC, FOVLabelTxt, PredDotObj, RadarCone1, RadarCone2, CHCircle, CHDotObj, RadarBg, RadarRing, RadarRing2, RadarH, RadarV, RadarSweep, RadarCenter, TargetLineObj}
    for _, o in ipairs(list) do pcall(function() o:Remove() end) end
    for _, o in ipairs(FOVPoly) do pcall(function() o:Remove() end) end
    for _, o in ipairs(FOVDots) do pcall(function() o:Remove() end) end
    for _, o in ipairs(CHLines) do pcall(function() o:Remove() end) end
    S.Silent = false S.Wallbang = false S.Aimbot = false S.Speed = false S.Spin = false S.NoClip = false S.Fly = false
    S.CFSpeed = false S.Bhop = false S.GravityOn = false S.CamFOVOn = false S.TimeOn = false
    pcall(function()
        Workspace.Gravity = origGravity
        Camera.FieldOfView = origCamFOV
        Lighting.Brightness = LightOrig.Brightness
        Lighting.ClockTime = LightOrig.ClockTime
        Lighting.FogEnd = LightOrig.FogEnd
        Lighting.GlobalShadows = LightOrig.GlobalShadows
        Lighting.Ambient = LightOrig.Ambient
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16 Camera.CameraSubject = hum end
    end)
    for hb, size in pairs(originalHitbox) do
        pcall(function() hb.Size = size hb.Transparency = 1 hb.CanCollide = true hb.CanTouch = true hb.Massless = false end)
    end
end

pcall(function() KodUI:OnUnload(cleanup) end)

Window:Notify({Title = "KOD HUB", Content = "Hood Rivals loaded", Type = "Success", Duration = 5})
end, function(e) return debug.traceback(tostring(e), 2) end)
if not __ok then
    local msg = "KOD HUB ERROR:\n" .. tostring(__err)
    warn(msg)
    pcall(function() if setclipboard then setclipboard(msg) end end)
    pcall(function()
        local g = Instance.new("ScreenGui")
        g.ResetOnSpawn = false
        g.Parent = (gethui and gethui()) or game:GetService("CoreGui")
        local t = Instance.new("TextLabel", g)
        t.Size = UDim2.new(0.9, 0, 0.5, 0)
        t.Position = UDim2.new(0.05, 0, 0.1, 0)
        t.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
        t.TextColor3 = Color3.fromRGB(255, 90, 90)
        t.TextWrapped = true
        t.TextScaled = false
        t.TextSize = 14
        t.TextXAlignment = Enum.TextXAlignment.Left
        t.TextYAlignment = Enum.TextYAlignment.Top
        t.Text = msg .. "\n\n(copiado al portapapeles)"
        local b = Instance.new("TextButton", g)
        b.Size = UDim2.new(0, 80, 0, 30)
        b.Position = UDim2.new(0.05, 0, 0.1, -34)
        b.Text = "Cerrar"
        b.MouseButton1Click:Connect(function() g:Destroy() end)
    end)
end
