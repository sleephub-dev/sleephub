--// ====================================================================
--// SLEEP HUB — ANIME PIXEL LEGENDS STANDALONE RECEIVER (NO KEY REQUIRED)
--// สคริปต์ฝั่งตัวรับของล้วน (ไม่ฟาร์ม / ไม่สุ่ม / ไม่ต้องใช้คีย์)
--// รองรับข้ามเซิร์ฟเวอร์ + ต่อคิวทีละจอ (30+ จอ) + Anti-AFK + กันหลุด
--// ====================================================================
if not game:IsLoaded() then game.Loaded:Wait() end

local Players           = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService       = game:GetService("HttpService")
local TeleportService   = game:GetService("TeleportService")
local GuiService        = game:GetService("GuiService")
local CoreGui           = game:GetService("CoreGui")
local VirtualUser       = game:GetService("VirtualUser")
local RunService        = game:GetService("RunService")
local Lighting          = game:GetService("Lighting")
local StarterGui        = game:GetService("StarterGui")
local UserInputService  = game:GetService("UserInputService")

while not Players.LocalPlayer do task.wait(0.1) end
local LocalPlayer = Players.LocalPlayer

-- ป้องกันรันซ้อน
if getgenv().__SLEEP_APL_RECEIVER_RUNNING then
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = "SLEEP HUB RECEIVER",
            Text = "ตัวรับของกำลังทำงานอยู่แล้ว!",
            Duration = 5,
        })
    end)
    return
end
getgenv().__SLEEP_APL_RECEIVER_RUNNING = true

-- อ่าน Config (รองรับทั้ง getgenv().ReceiverConfig และ getgenv().Config)
local rawCfg = (type(getgenv().ReceiverConfig) == "table" and getgenv().ReceiverConfig)
    or (type(getgenv().Config) == "table" and getgenv().Config)
    or {}
local atRaw = (type(rawCfg.AutoTrade) == "table" and rawCfg.AutoTrade) or rawCfg
local potRaw = (type(rawCfg.Potato) == "table" and rawCfg.Potato) or {}

local cfg = {
    AllowedSenders    = (type(atRaw.AllowedSenders) == "table" and atRaw.AllowedSenders) or {},
    AutoFindLowServer = (atRaw.AutoFindLowServer ~= false),
    MaxConcurrent     = math.max(1, math.min(5, tonumber(atRaw.MaxConcurrent) or 1)),
    BeaconUrl         = tostring(atRaw.BeaconUrl or "https://dashboard.sleephub.workers.dev/api/trade/beacon"):gsub("/+$", ""),
    LoaderUrl         = tostring(getgenv().ReceiverLoaderUrl or atRaw.LoaderUrl or "https://raw.githubusercontent.com/sleephub-dev/sleephub/main/receiver.lua"),
    FPS               = tonumber(potRaw.FPS or rawCfg.FPS) or 15,
    LowGraphics       = (potRaw.LowGraphics ~= false and rawCfg.LowGraphics ~= false),
    NoRender          = (potRaw.NoRender == true or rawCfg.NoRender == true),
    AntiAFK           = (potRaw.AntiAFK ~= false and rawCfg.AntiAFK ~= false),
    AutoReconnect     = (potRaw.AutoReconnect ~= false and rawCfg.AutoReconnect ~= false),
}

local function notify(title, text)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = title,
            Text = text,
            Duration = 6,
        })
    end)
end

local function getReqFn()
    if typeof(request) == "function" then return request end
    if typeof(http_request) == "function" then return http_request end
    if type(syn) == "table" and typeof(syn.request) == "function" then return syn.request end
    if type(fluxus) == "table" and typeof(fluxus.request) == "function" then return fluxus.request end
    if type(http) == "table" and typeof(http.request) == "function" then return http.request end
    return nil
end

-- ลดแลค & ตั้ง FPS
if cfg.FPS > 0 then
    pcall(function()
        if typeof(setfpscap) == "function" then setfpscap(cfg.FPS) end
    end)
end
if cfg.LowGraphics then
    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
        for _, v in ipairs(workspace:GetDescendants()) do
            if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") then
                v.Enabled = false
            end
        end
    end)
end
if cfg.NoRender then
    pcall(function() RunService:Set3dRenderingEnabled(false) end)
end

-- ตรวจเช็กชื่อผู้ส่งที่อนุญาต
local function isSenderAllowed(fromName)
    if type(cfg.AllowedSenders) ~= "table" or #cfg.AllowedSenders == 0 then
        return true
    end
    local low = string.lower(tostring(fromName or ""))
    for _, name in ipairs(cfg.AllowedSenders) do
        if string.lower(tostring(name or "")) == low then return true end
    end
    return false
end

-- สร้างโค้ดสำหรับ queue_on_teleport เพื่อรีโหลดตัวรับหลังวาร์ป/หลุด
local function serializeAllowed()
    local parts = {}
    for _, n in ipairs(cfg.AllowedSenders) do
        table.insert(parts, string.format("%q", tostring(n)))
    end
    return "{" .. table.concat(parts, ",") .. "}"
end

local function queueReceiverReload()
    pcall(function()
        local qot = queue_on_teleport
            or (type(syn) == "table" and syn.queue_on_teleport)
            or (type(fluxus) == "table" and fluxus.queue_on_teleport)
        if typeof(qot) ~= "function" then return end
        local code = string.format(
            'getgenv().ReceiverConfig={AllowedSenders=%s,AutoFindLowServer=%s,MaxConcurrent=%d,FPS=%d,LowGraphics=%s,NoRender=%s};loadstring(game:HttpGet(%q))()',
            serializeAllowed(),
            tostring(cfg.AutoFindLowServer),
            cfg.MaxConcurrent,
            cfg.FPS,
            tostring(cfg.LowGraphics),
            tostring(cfg.NoRender),
            cfg.LoaderUrl
        )
        qot(code)
    end)
end

-- Anti-AFK (3-Layer)
if cfg.AntiAFK then
    pcall(function()
        if typeof(getconnections) == "function" then
            for _, conn in ipairs(getconnections(LocalPlayer.Idled)) do
                pcall(function()
                    if conn.Disable then conn:Disable()
                    elseif conn.Disconnect then conn:Disconnect() end
                end)
            end
        end
    end)
    local function pulseAfk()
        pcall(function()
            local cam = workspace.CurrentCamera
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new(0, 0), cam and cam.CFrame or CFrame.new())
        end)
    end
    LocalPlayer.Idled:Connect(pulseAfk)
    task.spawn(function()
        while true do
            task.wait(240)
            pulseAfk()
            pcall(function() collectgarbage("collect") end)
        end
    end)
end

-- Auto Reconnect (4-Layer)
if cfg.AutoReconnect then
    local reconnecting = false
    local function doReconnect(reason)
        if reconnecting then return end
        reconnecting = true
        queueReceiverReload()
        task.spawn(function()
            task.wait(3)
            for attempt = 1, 8 do
                local ok = pcall(function()
                    TeleportService:Teleport(game.PlaceId, LocalPlayer)
                end)
                if ok then break end
                task.wait(5 + attempt * 2)
            end
            reconnecting = false
        end)
    end

    pcall(function()
        GuiService.ErrorMessageChanged:Connect(function(msg)
            if msg and tostring(msg) ~= "" then doReconnect(msg) end
        end)
    end)
    pcall(function()
        TeleportService.TeleportInitFailed:Connect(function()
            if getgenv().__SLEEP_REC_HOPPING then return end
            task.delay(4, function()
                if not getgenv().__SLEEP_REC_HOPPING then doReconnect("TeleportInitFailed") end
            end)
        end)
    end)
    pcall(function()
        local promptGui = CoreGui:FindFirstChild("RobloxPromptGui")
        if promptGui then
            local overlay = promptGui:FindFirstChild("promptOverlay")
            if overlay then
                overlay.ChildAdded:Connect(function(child)
                    if child.Name == "ErrorPrompt" then doReconnect("ErrorPrompt") end
                end)
            end
        end
    end)
end

-- สถานะเทรด
local state = {
    active = false,
    partner = "",
    youReady = false,
    themReady = false,
    completedCount = 0,
    lastStatus = "WAITING",
    beaconOk = false,
    lastTeleportAt = 0,
    failedJobIds = {},
    hopping = false,
}

local function dismissTradeDonePopup()
    pcall(function()
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        if not pg then return end
        for _, d in ipairs(pg:GetDescendants()) do
            if d.Name == "TradeDone" and d:IsA("GuiObject") then
                d:Destroy()
            end
        end
    end)
end

-- เชื่อมต่อ Remotes ของเกม Anime Pixel Legends
local Remotes = ReplicatedStorage:WaitForChild("Remotes", 30)
local tradeEv = Remotes and Remotes:WaitForChild("TradeEv", 15)
local tradeFn = Remotes and Remotes:WaitForChild("Trade", 15)

if not tradeEv or not tradeFn then
    notify("SLEEP HUB RECEIVER", "ไม่พบระบบ Trade ของเกมนี้ (ตรวจสอบว่าอยู่ใน Anime Pixel Legends)")
    return
end

tradeEv.OnClientEvent:Connect(function(evName, payload)
    if evName == "request" and type(payload) == "table" then
        if isSenderAllowed(payload.from) then
            state.lastStatus = "ACCEPT: " .. tostring(payload.from)
            task.spawn(function()
                task.wait(0.25)
                pcall(function() tradeFn:InvokeServer("yes", payload.fromId) end)
            end)
        else
            pcall(function() tradeFn:InvokeServer("no", payload.fromId) end)
        end
        return
    end

    if evName == "open" or evName == "update" then
        if type(payload) == "table" then
            state.active = true
            state.partner = tostring(payload.partner or "")
            state.youReady = payload.youReady == true
            state.themReady = payload.themReady == true
            state.lastStatus = "TRADING: " .. state.partner

            if state.themReady and not state.youReady then
                task.spawn(function()
                    task.wait(0.45)
                    if state.active and state.themReady and not state.youReady then
                        pcall(function() tradeFn:InvokeServer("ready", true) end)
                    end
                end)
            end
        end
        return
    end

    if evName == "done" then
        state.active = false
        state.youReady = false
        state.themReady = false
        state.partner = ""
        state.completedCount = state.completedCount + 1
        state.lastStatus = "DONE #" .. tostring(state.completedCount)
        task.delay(0.6, dismissTradeDonePopup)
        return
    end

    if evName == "closed" or evName == "declined" or evName == "failed" then
        state.active = false
        state.youReady = false
        state.themReady = false
        state.partner = ""
        state.lastStatus = "WAITING"
    end
end)

-- ยิง Beacon บอกพิกัดห้องให้จอไก่ข้ามเซิร์ฟเวอร์ (ไม่ต้องใช้คีย์!)
local function sendBeacon()
    local reqFn = getReqFn()
    if not reqFn then return false end
    local okEnc, body = pcall(HttpService.JSONEncode, HttpService, {
        licenseKey = "RECEIVER",
        username = LocalPlayer.Name,
        userId = LocalPlayer.UserId,
        placeId = game.PlaceId,
        jobId = game.JobId,
        players = #Players:GetPlayers(),
        maxPlayers = Players.MaxPlayers or 24,
        maxConcurrent = cfg.MaxConcurrent,
    })
    if not okEnc then return false end
    local okReq, res = pcall(reqFn, {
        Url = cfg.BeaconUrl,
        Method = "POST",
        Headers = { ["Content-Type"] = "application/json" },
        Body = body,
    })
    local ok = okReq and type(res) == "table" and (res.StatusCode == 200 or res.Success == true)
    state.beaconOk = ok
    return ok
end

-- ดึงรายชื่อเซิร์ฟเวอร์จาก Cloudflare แคชก่อน (กันติด 429) แล้วค่อย fallback ไป Roblox ตรง
local function fetchLowServers()
    local reqFn = getReqFn()
    if not reqFn then return {} end
    local apiUrl = tostring(cfg.BeaconUrl or ""):gsub("/api/.*$", "/api/servers?placeId=" .. tostring(game.PlaceId))
    if apiUrl ~= "" then
        local okW, resW = pcall(reqFn, { Url = apiUrl, Method = "GET" })
        if okW and type(resW) == "table" then
            local okJ, objW = pcall(HttpService.JSONDecode, HttpService, tostring(resW.Body or resW.body or ""))
            if okJ and type(objW) == "table" and type(objW.servers) == "table" and #objW.servers > 0 then
                return objW.servers
            end
        end
    end
    local url = "https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Asc&limit=100"
    local okReq, res = pcall(reqFn, { Url = url, Method = "GET" })
    if okReq and type(res) == "table" then
        local okDec, obj = pcall(HttpService.JSONDecode, HttpService, tostring(res.Body or res.body or ""))
        if okDec and type(obj) == "table" and type(obj.data) == "table" then
            return obj.data
        end
    end
    return {}
end

-- ย้ายไปเซิร์ฟคนน้อยอัตโนมัติเมื่อห้องใกล้เต็ม (สุ่มห้องคนน้อยจริง + ลองสูงสุด 5 ห้อง ไม่เด้งกลับห้องเดิม)
local function hopToLowServer()
    if state.hopping then return false end
    state.hopping = true
    getgenv().__SLEEP_REC_HOPPING = true
    local now = os.clock()
    for jid, exp in pairs(state.failedJobIds) do
        if exp <= now then state.failedJobIds[jid] = nil end
    end

    local servers = fetchLowServers()
    local primaryPool, fallbackPool = {}, {}
    for _, srv in ipairs(servers) do
        if type(srv) == "table" and srv.id then
            local sid = tostring(srv.id)
            if sid ~= game.JobId and not state.failedJobIds[sid] then
                local p = tonumber(srv.playing) or 99
                local m = tonumber(srv.maxPlayers) or 24
                if p >= 2 and p <= math.max(2, m - 6) then
                    table.insert(primaryPool, sid)
                elseif p >= 1 and p <= math.max(1, m - 4) then
                    table.insert(fallbackPool, sid)
                end
            end
        end
    end

    local pool = (#primaryPool > 0) and primaryPool or fallbackPool
    if #pool == 0 then
        state.hopping = false
        getgenv().__SLEEP_REC_HOPPING = false
        return false
    end

    for i = #pool, 2, -1 do
        local j = math.random(1, i)
        pool[i], pool[j] = pool[j], pool[i]
    end

    queueReceiverReload()
    local maxTries = math.min(5, #pool)
    for idx = 1, maxTries do
        local targetId = pool[idx]
        local failedThis = false
        local conn = nil
        conn = TeleportService.TeleportInitFailed:Connect(function()
            failedThis = true
        end)
        local okTp = pcall(function()
            TeleportService:TeleportToPlaceInstance(game.PlaceId, targetId, LocalPlayer)
        end)
        if not okTp then
            failedThis = true
        else
            local t0 = os.clock()
            while not failedThis and (os.clock() - t0) < 4.5 do
                task.wait(0.25)
            end
        end
        if conn then pcall(function() conn:Disconnect() end) end
        if not failedThis then
            state.hopping = false
            getgenv().__SLEEP_REC_HOPPING = false
            return true
        end
        state.failedJobIds[targetId] = os.clock() + 300
        task.wait(0.8)
    end
    state.hopping = false
    getgenv().__SLEEP_REC_HOPPING = false
    return false
end

-- ลูปหลัก: ยิง Beacon ทุก 25 วินาที + เช็กเซิร์ฟเต็ม
task.spawn(function()
    sendBeacon()
    notify("SLEEP HUB RECEIVER", "พร้อมรับของแล้ว! (" .. LocalPlayer.Name .. " • ไม่ต้องใช้คีย์)")
    while true do
        task.wait(25)
        sendBeacon()
        if cfg.AutoFindLowServer and not state.active and (os.clock() - state.lastTeleportAt >= 60) then
            local pNow = #Players:GetPlayers()
            local pMax = Players.MaxPlayers or 24
            if pNow >= math.max(10, pMax - 3) then
                state.lastTeleportAt = os.clock()
                state.lastStatus = "HOPPING LOW-POP..."
                hopToLowServer()
            end
        end
    end
end)

-- มินิ HUD แสดงสถานะตัวรับของ (เบามาก ลากย้ายได้ + กดสลับปิดภาพ 3D ได้)
task.spawn(function()
    local pg = LocalPlayer:WaitForChild("PlayerGui")
    local old = pg:FindFirstChild("SleepHubReceiverHUD")
    if old then old:Destroy() end

    local sg = Instance.new("ScreenGui")
    sg.Name = "SleepHubReceiverHUD"
    sg.IgnoreGuiInset = true
    sg.DisplayOrder = 999
    sg.ResetOnSpawn = false
    sg.Parent = pg

    local pill = Instance.new("Frame")
    pill.Size = UDim2.fromOffset(278, 54)
    pill.Position = UDim2.new(0, 16, 0, 74)
    pill.BackgroundColor3 = Color3.fromRGB(16, 12, 18)
    pill.BackgroundTransparency = 0.08
    pill.BorderSizePixel = 0
    pill.Parent = sg
    Instance.new("UICorner", pill).CornerRadius = UDim.new(0, 10)
    local st = Instance.new("UIStroke", pill)
    st.Color = Color3.fromRGB(255, 0, 108)
    st.Thickness = 1.4
    st.Transparency = 0.25

    local dot = Instance.new("Frame")
    dot.Size = UDim2.fromOffset(9, 9)
    dot.Position = UDim2.fromOffset(12, 13)
    dot.BackgroundColor3 = Color3.fromRGB(50, 235, 115)
    dot.BorderSizePixel = 0
    dot.Parent = pill
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local titleLbl = Instance.new("TextLabel")
    titleLbl.Size = UDim2.fromOffset(185, 18)
    titleLbl.Position = UDim2.fromOffset(27, 8)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Font = Enum.Font.GothamBold
    titleLbl.TextSize = 12
    titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.Text = "SLEEP HUB RECEIVER (FREE)"
    titleLbl.Parent = pill

    local subLbl = Instance.new("TextLabel")
    subLbl.Size = UDim2.fromOffset(200, 18)
    subLbl.Position = UDim2.fromOffset(12, 29)
    subLbl.BackgroundTransparency = 1
    subLbl.Font = Enum.Font.GothamMedium
    subLbl.TextSize = 11
    subLbl.TextColor3 = Color3.fromRGB(203, 213, 225)
    subLbl.TextXAlignment = Enum.TextXAlignment.Left
    subLbl.TextTruncate = Enum.TextTruncate.AtEnd
    subLbl.Text = "WAITING | DONE: 0"
    subLbl.Parent = pill

    local is3DOff = cfg.NoRender
    local btn3D = Instance.new("TextButton")
    btn3D.Size = UDim2.fromOffset(52, 26)
    btn3D.Position = UDim2.new(1, -60, 0.5, -13)
    btn3D.BackgroundColor3 = is3DOff and Color3.fromRGB(255, 0, 108) or Color3.fromRGB(34, 24, 38)
    btn3D.Font = Enum.Font.GothamBold
    btn3D.TextSize = 10
    btn3D.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn3D.Text = is3DOff and "3D OFF" or "3D ON"
    btn3D.Parent = pill
    Instance.new("UICorner", btn3D).CornerRadius = UDim.new(0, 6)

    btn3D.MouseButton1Click:Connect(function()
        is3DOff = not is3DOff
        pcall(function() RunService:Set3dRenderingEnabled(not is3DOff) end)
        btn3D.Text = is3DOff and "3D OFF" or "3D ON"
        btn3D.BackgroundColor3 = is3DOff and Color3.fromRGB(255, 0, 108) or Color3.fromRGB(34, 24, 38)
    end)

    -- ลากย้ายตำแหน่งได้
    local dragging, dragStart, startPos = false, nil, nil
    pill.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = pill.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            pill.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    while sg.Parent do
        local pNow = #Players:GetPlayers()
        local pMax = Players.MaxPlayers or 24
        dot.BackgroundColor3 = state.active and Color3.fromRGB(255, 200, 40) or (state.beaconOk and Color3.fromRGB(50, 235, 115) or Color3.fromRGB(244, 63, 94))
        subLbl.Text = string.format("%s | DONE: %d | %d/%d", state.lastStatus, state.completedCount, pNow, pMax)
        task.wait(1)
    end
end)
