local Players   = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local UIS        = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local request = (http and http.request) or http_request or (fluxus and fluxus.request) or request
local task, pcall, pairs, ipairs = task, pcall, pairs, ipairs

local plr = Players.LocalPlayer
local api = "https://laggerr-production.up.railway.app"

-- ============================================================
-- COLORS
-- ============================================================
local C = {
    bg          = Color3.fromRGB(10, 10, 15),
    bgRow       = Color3.fromRGB(16, 16, 24),
    bgRowHover  = Color3.fromRGB(24, 24, 36),
    border      = Color3.fromRGB(100, 40, 180),
    purple1     = Color3.fromRGB(130, 40, 230),
    purple2     = Color3.fromRGB(180, 80, 255),
    white       = Color3.fromRGB(255, 255, 255),
    labelText   = Color3.fromRGB(240, 240, 255),
    subText     = Color3.fromRGB(180, 180, 200),
    green       = Color3.fromRGB(80, 255, 120),
    accentA     = Color3.fromRGB(74,  26, 160),
    accentB     = Color3.fromRGB(12,  48,  96),
    accentC     = Color3.fromRGB(110, 14, 120),
}

local function rnd(len)
    local s = ""
    for i = 1, len do s = s .. string.char(math.random(97, 122)) end
    return s
end

-- ============================================================
-- LOADING SCREEN
-- ============================================================
local loadGui = Instance.new("ScreenGui")
loadGui.Name = rnd(12)
loadGui.Parent = game:GetService("CoreGui")
loadGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
loadGui.IgnoreGuiInset = true

local loadBg = Instance.new("Frame", loadGui)
loadBg.Size = UDim2.new(1, 0, 1, 0)
loadBg.BackgroundColor3 = Color3.fromRGB(12, 11, 18)
loadBg.BorderSizePixel = 0
loadBg.ZIndex = 1

local function makeGridLine(isHoriz, idx, total)
    local gl = Instance.new("Frame", loadBg)
    gl.BackgroundColor3 = Color3.fromRGB(80, 40, 160)
    gl.BackgroundTransparency = 0.92
    gl.BorderSizePixel = 0
    gl.ZIndex = 2
    if isHoriz then
        gl.Size = UDim2.new(1, 0, 0, 1)
        gl.Position = UDim2.new(0, 0, idx/total, 0)
    else
        gl.Size = UDim2.new(0, 1, 1, 0)
        gl.Position = UDim2.new(idx/total, 0, 0, 0)
    end
end
for i = 1, 12 do makeGridLine(true,  i, 12) end
for i = 1, 20 do makeGridLine(false, i, 20) end

local function makeCornerBracket(xScale, yScale, xFlip, yFlip)
    local size = 28
    local function line(w, h, xOff, yOff)
        local f = Instance.new("Frame", loadBg)
        f.BackgroundColor3 = Color3.fromRGB(140, 80, 255)
        f.BorderSizePixel = 0
        f.ZIndex = 4
        f.Size = UDim2.new(0, w, 0, h)
        f.Position = UDim2.new(xScale, xFlip * xOff, yScale, yFlip * yOff)
    end
    line(size, 3, 0, 0)
    line(3, size, 0, 0)
end
makeCornerBracket(0, 0,  1,  1)
makeCornerBracket(1, 0, -1,  1)
makeCornerBracket(0, 1,  1, -1)
makeCornerBracket(1, 1, -1, -1)

local scanLine = Instance.new("Frame", loadBg)
scanLine.Size = UDim2.new(1, 0, 0, 3)
scanLine.BackgroundColor3 = Color3.fromRGB(160, 80, 255)
scanLine.BackgroundTransparency = 0.5
scanLine.BorderSizePixel = 0
scanLine.ZIndex = 3
local scanGrad = Instance.new("UIGradient", scanLine)
scanGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.fromRGB(0,0,0)),
    ColorSequenceKeypoint.new(0.2, Color3.fromRGB(160,80,255)),
    ColorSequenceKeypoint.new(0.8, Color3.fromRGB(200,120,255)),
    ColorSequenceKeypoint.new(1,   Color3.fromRGB(0,0,0)),
})

local card = Instance.new("Frame", loadBg)
card.Size = UDim2.new(0, 360, 0, 280)
card.Position = UDim2.new(0.5, -180, 0.5, -140)
card.BackgroundColor3 = Color3.fromRGB(28, 26, 34)
card.BorderSizePixel = 0
card.ZIndex = 5
Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)
local cardStroke = Instance.new("UIStroke", card)
cardStroke.Color = Color3.fromRGB(60, 56, 72)
cardStroke.Thickness = 1.5

local cardTopBar = Instance.new("Frame", card)
cardTopBar.Size = UDim2.new(1, 0, 0, 34)
cardTopBar.BackgroundColor3 = Color3.fromRGB(18, 16, 24)
cardTopBar.BorderSizePixel = 0
cardTopBar.ZIndex = 6
Instance.new("UICorner", cardTopBar).CornerRadius = UDim.new(0, 8)
local ctbFill = Instance.new("Frame", cardTopBar)
ctbFill.Size = UDim2.new(1, 0, 0, 10)
ctbFill.Position = UDim2.new(0, 0, 1, -10)
ctbFill.BackgroundColor3 = Color3.fromRGB(18, 16, 24)
ctbFill.BorderSizePixel = 0
ctbFill.ZIndex = 6
local cardTopLine = Instance.new("Frame", cardTopBar)
cardTopLine.Size = UDim2.new(1, 0, 0, 1)
cardTopLine.Position = UDim2.new(0, 0, 1, -1)
cardTopLine.BackgroundColor3 = Color3.fromRGB(60, 56, 72)
cardTopLine.BorderSizePixel = 0
cardTopLine.ZIndex = 7
local cardTopTxt = Instance.new("TextLabel", cardTopBar)
cardTopTxt.BackgroundTransparency = 1
cardTopTxt.Size = UDim2.new(1, -20, 1, 0)
cardTopTxt.Position = UDim2.new(0, 12, 0, 0)
cardTopTxt.Text = "Nexus Hub  •  Initializing..."
cardTopTxt.TextColor3 = Color3.fromRGB(148, 144, 160)
cardTopTxt.TextSize = 12
cardTopTxt.Font = Enum.Font.Gotham
cardTopTxt.TextXAlignment = Enum.TextXAlignment.Left
cardTopTxt.ZIndex = 8

local statusDot = Instance.new("Frame", cardTopBar)
statusDot.Size = UDim2.new(0, 7, 0, 7)
statusDot.Position = UDim2.new(1, -20, 0.5, -3)
statusDot.BackgroundColor3 = Color3.fromRGB(110, 80, 220)
statusDot.BorderSizePixel = 0
statusDot.ZIndex = 8
Instance.new("UICorner", statusDot).CornerRadius = UDim.new(1, 0)

local titleLbl = Instance.new("TextLabel", card)
titleLbl.BackgroundTransparency = 1
titleLbl.Size = UDim2.new(1, -20, 0, 44)
titleLbl.Position = UDim2.new(0, 10, 0, 42)
titleLbl.Text = "NEXUS HUB"
titleLbl.TextColor3 = Color3.fromRGB(232, 230, 238)
titleLbl.TextSize = 34
titleLbl.Font = Enum.Font.GothamBlack
titleLbl.TextXAlignment = Enum.TextXAlignment.Center
titleLbl.ZIndex = 7
local titleGrad = Instance.new("UIGradient", titleLbl)
titleGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.fromRGB(180, 120, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(232, 230, 238)),
    ColorSequenceKeypoint.new(1,   Color3.fromRGB(140, 80, 255)),
})

local subLbl = Instance.new("TextLabel", card)
subLbl.BackgroundTransparency = 1
subLbl.Size = UDim2.new(1, -20, 0, 18)
subLbl.Position = UDim2.new(0, 10, 0, 86)
subLbl.Text = ""
subLbl.TextColor3 = Color3.fromRGB(140, 135, 155)
subLbl.TextSize = 12
subLbl.Font = Enum.Font.Gotham
subLbl.TextXAlignment = Enum.TextXAlignment.Center
subLbl.ZIndex = 7

local divider = Instance.new("Frame", card)
divider.Size = UDim2.new(1, -24, 0, 1)
divider.Position = UDim2.new(0, 12, 0, 110)
divider.BackgroundColor3 = Color3.fromRGB(60, 56, 72)
divider.BorderSizePixel = 0
divider.ZIndex = 6

-- ============================================================
-- CHANGED: Module names/subs updated for Escape Tsunami theme
-- ============================================================
local moduleData = {
    { label = "Wave Predictor",      sub = "Tsunami detection module",   col = Color3.fromRGB(110, 80, 220) },
    { label = "Speed Boost Engine",  sub = "Sprint multiplier module",   col = Color3.fromRGB(70, 130, 220) },
    { label = "Safe Zone Finder",    sub = "Evacuation route module",    col = Color3.fromRGB(150, 60, 200) },
}
local modFrames = {}
for i, m in ipairs(moduleData) do
    local row = Instance.new("Frame", card)
    row.BackgroundColor3 = Color3.fromRGB(36, 34, 44)
    row.BorderSizePixel = 0
    row.Size = UDim2.new(1, -20, 0, 38)
    row.Position = UDim2.new(0, 10, 0, 118 + (i-1) * 44)
    row.ZIndex = 7
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)
    local rs = Instance.new("UIStroke", row)
    rs.Color = Color3.fromRGB(60, 56, 72) ; rs.Thickness = 1

    local titleL = Instance.new("TextLabel", row)
    titleL.BackgroundTransparency = 1
    titleL.Size = UDim2.new(1, -90, 0, 18)
    titleL.Position = UDim2.new(0, 12, 0, 4)
    titleL.Text = m.label
    titleL.TextColor3 = Color3.fromRGB(232, 230, 238)
    titleL.TextSize = 13
    titleL.Font = Enum.Font.GothamBold
    titleL.TextXAlignment = Enum.TextXAlignment.Left
    titleL.ZIndex = 8

    local subL = Instance.new("TextLabel", row)
    subL.BackgroundTransparency = 1
    subL.Size = UDim2.new(1, -90, 0, 14)
    subL.Position = UDim2.new(0, 12, 0, 21)
    subL.Text = m.sub
    subL.TextColor3 = Color3.fromRGB(148, 144, 160)
    subL.TextSize = 10
    subL.Font = Enum.Font.Gotham
    subL.TextXAlignment = Enum.TextXAlignment.Left
    subL.ZIndex = 8

    local pill = Instance.new("Frame", row)
    pill.Size = UDim2.new(0, 70, 0, 22)
    pill.Position = UDim2.new(1, -80, 0.5, -11)
    pill.BackgroundColor3 = Color3.fromRGB(42, 40, 52)
    pill.BorderSizePixel = 0
    pill.ZIndex = 8
    Instance.new("UICorner", pill).CornerRadius = UDim.new(0, 6)
    local pillS = Instance.new("UIStroke", pill)
    pillS.Color = Color3.fromRGB(60, 56, 72) ; pillS.Thickness = 1

    local pillTxt = Instance.new("TextLabel", pill)
    pillTxt.BackgroundTransparency = 1
    pillTxt.Size = UDim2.new(1, 0, 1, 0)
    pillTxt.Text = "Pending"
    pillTxt.TextColor3 = Color3.fromRGB(148, 144, 160)
    pillTxt.TextSize = 10
    pillTxt.Font = Enum.Font.GothamBold
    pillTxt.TextXAlignment = Enum.TextXAlignment.Center
    pillTxt.ZIndex = 9

    table.insert(modFrames, { row=row, pill=pillTxt, stroke=rs, col=m.col })
end

local barTrack = Instance.new("Frame", card)
barTrack.Size = UDim2.new(1, -20, 0, 8)
barTrack.Position = UDim2.new(0, 10, 0, 252)
barTrack.BackgroundColor3 = Color3.fromRGB(42, 40, 52)
barTrack.BorderSizePixel = 0
barTrack.ZIndex = 7
barTrack.ClipsDescendants = true
Instance.new("UICorner", barTrack).CornerRadius = UDim.new(1, 0)

local barFill = Instance.new("Frame", barTrack)
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(110, 80, 220)
barFill.BorderSizePixel = 0
barFill.ZIndex = 8
Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)
local bfGrad = Instance.new("UIGradient", barFill)
bfGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.fromRGB(80, 20, 180)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(130, 70, 240)),
    ColorSequenceKeypoint.new(1,   Color3.fromRGB(190, 120, 255)),
})

local barShim = Instance.new("Frame", barFill)
barShim.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
barShim.BackgroundTransparency = 0.6
barShim.BorderSizePixel = 0
barShim.Size = UDim2.new(0, 50, 1, 0)
barShim.Position = UDim2.new(0, -60, 0, 0)
barShim.ZIndex = 9
Instance.new("UICorner", barShim).CornerRadius = UDim.new(1, 0)
local bsGrad = Instance.new("UIGradient", barShim)
bsGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.4, 0.3),
    NumberSequenceKeypoint.new(0.6, 0.3),
    NumberSequenceKeypoint.new(1, 1),
})

local pctLbl = Instance.new("TextLabel", card)
pctLbl.BackgroundTransparency = 1
pctLbl.Size = UDim2.new(0, 50, 0, 18)
pctLbl.Position = UDim2.new(1, -60, 0, 262)
pctLbl.Text = "0%"
pctLbl.TextColor3 = Color3.fromRGB(110, 80, 220)
pctLbl.TextSize = 12
pctLbl.Font = Enum.Font.GothamBlack
pctLbl.TextXAlignment = Enum.TextXAlignment.Right
pctLbl.ZIndex = 7

local statusLbl = Instance.new("TextLabel", card)
statusLbl.BackgroundTransparency = 1
statusLbl.Size = UDim2.new(1, -70, 0, 18)
statusLbl.Position = UDim2.new(0, 10, 0, 262)
statusLbl.Text = "Initializing..."
statusLbl.TextColor3 = Color3.fromRGB(148, 144, 160)
statusLbl.TextSize = 11
statusLbl.Font = Enum.Font.Gotham
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.ZIndex = 7

-- ============================================================
-- LOADING ANIMATIONS
-- ============================================================
local loadDone = false

-- CHANGED: Subtitle lines updated for Escape Tsunami theme
local subtitleLines = {
    "TRUE V5  •  ESCAPE TSUNAMI EDITION",
    "SCANNING WAVE PATTERNS...",
    "CALCULATING ESCAPE ROUTES...",
    "LOADING SPEED MODULES...",
    "DETECTING WATER LEVELS...",
    "MAPPING SAFE ZONES...",
    "SYNCING TSUNAMI ALERTS...",
    "ALMOST READY...",
}

-- CHANGED: Loading messages updated for Escape Tsunami theme
local loadingMessages = {
    "Connecting to server...",
    "Scanning wave patterns...",
    "Calculating escape routes...",
    "Detecting water levels...",
    "Mapping safe zones...",
    "Loading speed modules...",
    "Syncing tsunami alerts...",
    "Activating sprint boost...",
    "Verifying route integrity...",
    "Scanning high ground...",
    "Finalizing evacuation plan...",
    "Establishing wave tracker...",
    "Almost there...",
    "Optimizing escape paths...",
    "Calibrating wave sensors...",
}

-- 1. Scan line sweep
task.spawn(function()
    while not loadDone do
        TweenService:Create(scanLine, TweenInfo.new(2.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
            {Position = UDim2.new(0, 0, 1, -3)}):Play()
        task.wait(2.5)
        TweenService:Create(scanLine, TweenInfo.new(2.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
            {Position = UDim2.new(0, 0, 0, 0)}):Play()
        task.wait(2.5)
    end
end)

-- 2. Blinking status dot
task.spawn(function()
    while not loadDone do
        TweenService:Create(statusDot, TweenInfo.new(0.5), {BackgroundTransparency = 0.8}):Play()
        task.wait(0.5)
        TweenService:Create(statusDot, TweenInfo.new(0.5), {BackgroundTransparency = 0}):Play()
        task.wait(0.5)
    end
    statusDot.BackgroundColor3 = Color3.fromRGB(60, 200, 100)
    TweenService:Create(statusDot, TweenInfo.new(0.3), {BackgroundTransparency = 0}):Play()
end)

-- 3. Title gradient rotation
task.spawn(function()
    local hue = 0
    while not loadDone do
        hue = (hue + 1) % 360
        titleGrad.Rotation = hue
        task.wait(0.03)
    end
end)

-- 4. Typewriter subtitle
task.spawn(function()
    local si = 1
    while not loadDone do
        local line = subtitleLines[si]
        subLbl.Text = ""
        for c = 1, #line do
            if loadDone then break end
            subLbl.Text = line:sub(1, c) .. "█"
            task.wait(0.04)
        end
        subLbl.Text = line
        task.wait(1.0)
        for c = #line, 0, -1 do
            if loadDone then break end
            subLbl.Text = line:sub(1, c)
            task.wait(0.02)
        end
        si = (si % #subtitleLines) + 1
        task.wait(0.2)
    end
end)

-- 5. Bar shimmer loop
task.spawn(function()
    while not loadDone do
        barShim.Position = UDim2.new(0, -60, 0, 0)
        TweenService:Create(barShim, TweenInfo.new(0.7, Enum.EasingStyle.Linear),
            {Position = UDim2.new(1, 10, 0, 0)}):Play()
        task.wait(0.75)
    end
end)

-- ============================================================
-- MAIN LOAD SEQUENCE
-- ============================================================

-- CHANGED: Stage checkpoint messages updated for Escape Tsunami theme
local stageCheckpoints = {
    {pct=28, idx=1, msg="Loading Wave Predictor..."},
    {pct=58, idx=2, msg="Initializing Speed Boost Engine..."},
    {pct=86, idx=3, msg="Activating Safe Zone Finder..."},
    {pct=96, idx=nil, msg="Finalizing escape systems..."},
}
local nextStage = 1
local msgIdx = 1

local function applyStageCheckpoint(sc)
    statusLbl.Text = sc.msg
    cardTopTxt.Text = "Nexus Hub  •  " .. sc.msg
    if sc.idx then
        if sc.idx > 1 then
            local prev = modFrames[sc.idx - 1]
            prev.pill.Text = "✓ Loaded"
            prev.pill.TextColor3 = Color3.fromRGB(80, 200, 120)
            TweenService:Create(prev.row, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(30, 44, 34)}):Play()
            TweenService:Create(prev.stroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(40, 100, 60)}):Play()
        end
        local cur = modFrames[sc.idx]
        cur.pill.Text = "Loading..."
        cur.pill.TextColor3 = cur.col
        TweenService:Create(cur.stroke, TweenInfo.new(0.2), {Color = cur.col}):Play()
    end
end

local PHASE1_STEPS  = 96
local PHASE1_TIME   = 10.0
local PHASE1_STEP_T = PHASE1_TIME / PHASE1_STEPS

TweenService:Create(barFill, TweenInfo.new(PHASE1_TIME, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    {Size = UDim2.new(0.96, 0, 1, 0)}):Play()

for i = 0, PHASE1_STEPS do
    local pct = i
    pctLbl.Text = pct .. "%"

    while nextStage <= #stageCheckpoints and pct >= stageCheckpoints[nextStage].pct do
        applyStageCheckpoint(stageCheckpoints[nextStage])
        nextStage = nextStage + 1
    end

    if i % 10 == 0 then
        statusLbl.Text = loadingMessages[((msgIdx - 1) % #loadingMessages) + 1]
        msgIdx = msgIdx + 1
    end

    task.wait(PHASE1_STEP_T)
end

local PHASE2_TIME = 290.0

-- CHANGED: Slow messages updated for Escape Tsunami theme
local slowMessages = {
    "Analyzing incoming wave data...",
    "Recalculating flood zones...",
    "Scanning coastal terrain...",
    "Patching route algorithms...",
    "Rebuilding elevation maps...",
    "Synchronizing with wave node...",
    "Bypassing flood barriers...",
    "Finalizing escape payload...",
    "Cross-referencing safe zones...",
    "Waiting for wave clearance...",
    "Validating sprint vectors...",
    "Calibrating tsunami sensors...",
}

TweenService:Create(barFill, TweenInfo.new(PHASE2_TIME, Enum.EasingStyle.Linear),
    {Size = UDim2.new(1, 0, 1, 0)}):Play()

local slowMsgIdx = 1
task.spawn(function()
    while not loadDone do
        statusLbl.Text = slowMessages[((slowMsgIdx - 1) % #slowMessages) + 1]
        cardTopTxt.Text = "Nexus Hub  •  " .. slowMessages[((slowMsgIdx - 1) % #slowMessages) + 1]
        slowMsgIdx = slowMsgIdx + 1
        task.wait(15)
    end
end)

local phase2Start = tick()
local currentPct = 96
while currentPct < 99 do
    local elapsed = tick() - phase2Start
    local newPct = 96 + math.floor((elapsed / PHASE2_TIME) * 4)
    if newPct > currentPct and newPct < 100 then
        currentPct = newPct
        pctLbl.Text = currentPct .. "%"
    end
    task.wait(1)
end

local phase2Remaining = PHASE2_TIME - (tick() - phase2Start)
if phase2Remaining > 0 then
    task.wait(phase2Remaining)
end

-- ── FINISH ──
for _, mf in ipairs(modFrames) do
    mf.pill.Text = "✓ Loaded"
    mf.pill.TextColor3 = Color3.fromRGB(80, 200, 120)
    TweenService:Create(mf.row, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(30, 44, 34)}):Play()
    TweenService:Create(mf.stroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(40, 100, 60)}):Play()
end

pctLbl.Text = "100%"
pctLbl.TextColor3 = Color3.fromRGB(80, 200, 120)
statusLbl.Text = "Ready to Escape!"
statusLbl.TextColor3 = Color3.fromRGB(80, 200, 120)
cardTopTxt.Text = "Nexus Hub  •  Escape systems ready ✓"
cardTopTxt.TextColor3 = Color3.fromRGB(80, 200, 120)
subLbl.Text = "READY TO ESCAPE ✓"
subLbl.TextColor3 = Color3.fromRGB(80, 200, 120)
TweenService:Create(barFill, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(30, 160, 80)}):Play()
loadDone = true

task.wait(0.9)

-- ── Fade out ──
TweenService:Create(card, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
    {BackgroundTransparency = 1, Position = UDim2.new(0.5, -180, 0.44, -140)}):Play()
TweenService:Create(cardStroke, TweenInfo.new(0.3), {Transparency = 1}):Play()
TweenService:Create(loadBg, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
    {BackgroundTransparency = 1}):Play()
for _, lbl in ipairs({titleLbl, subLbl, statusLbl, pctLbl, cardTopTxt}) do
    TweenService:Create(lbl, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
end
for _, mf in ipairs(modFrames) do
    TweenService:Create(mf.row, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
    TweenService:Create(mf.pill, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
end

task.wait(0.55)
loadGui:Destroy()

print("Nexus Hub — Loading complete!")
