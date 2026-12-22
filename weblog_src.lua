--// ====================================================================
--// SLEEP HUB — WEB LOG ONLY (ANIME PIXEL LEGENDS | 39 THB / 30 DAYS)
--// Lightweight Telemetry Logger — Compatible with ANY Farm Script!
--// Supports KeyAuth Level 1 (Full) & Level 2 (weblog)
--// ====================================================================
if not game:IsLoaded() then game.Loaded:Wait() end

if _G.__SLEEP_WEBLOG_RUNNING then return end
_G.__SLEEP_WEBLOG_RUNNING = true

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local StarterGui = game:GetService("StarterGui")
local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()

local ucfg = type(getgenv().WebLogConfig) == "table" and getgenv().WebLogConfig or {}
local WEB_URL = tostring(ucfg.Url or "https://dashboard.sleephub.workers.dev/api/log")
local INTERVAL = math.max(15, tonumber(ucfg.Interval) or 30)
local MACHINE_NAME = tostring(ucfg.MachineName or getgenv().machine or "PC-01")

local function notify(title, msg)
    warn("[SLEEP WEBLOG] " .. tostring(title) .. ": " .. tostring(msg))
    pcall(function()
        StarterGui:SetCore("SendNotification", { Title = title, Text = msg, Duration = 8 })
    end)
end

local function getReqFn()
    return (type(syn) == "table" and typeof(syn.request) == "function" and syn.request)
        or (type(http) == "table" and typeof(http.request) == "function" and http.request)
        or (typeof(http_request) == "function" and http_request)
        or (typeof(request) == "function" and request)
        or (type(fluxus) == "table" and typeof(fluxus.request) == "function" and fluxus.request)
end

local function cleanKeyStr(s)
    if type(s) ~= "string" then return "" end
    return s:gsub("[^%w%-_]", "")
end

local function readUserKey()
    local cands = { getgenv().key, getgenv().Key, ucfg.Key, ucfg.LicenseKey }
    for _, v in ipairs(cands) do
        local c = cleanKeyStr(v)
        if c ~= "" then return c end
    end
    local fk = ""
    pcall(function()
        if typeof(isfile) == "function" and typeof(readfile) == "function" and isfile("sleepshop_weblog_key.txt") then
            fk = cleanKeyStr(readfile("sleepshop_weblog_key.txt"))
        end
    end)
    return fk
end

local function getCleanHwid(reqFn)
    local hwid = nil
    pcall(function()
        if typeof(gethwid) == "function" then hwid = gethwid() end
        if (not hwid or hwid == "") and typeof(get_hwid) == "function" then hwid = get_hwid() end
        if (not hwid or hwid == "") and type(syn) == "table" and typeof(syn.get_hwid) == "function" then hwid = syn.get_hwid() end
        if (not hwid or hwid == "") and type(fluxus) == "table" and typeof(fluxus.get_hwid) == "function" then hwid = fluxus.get_hwid() end
    end)
    if hwid and tostring(hwid):gsub("%s+", "") ~= "" then
        hwid = "HWID_" .. tostring(hwid):gsub("%s+", "")
    end
    if not hwid or hwid == "" then
        pcall(function()
            local uis = game:GetService("UserInputService")
            if not uis.TouchEnabled then
                local cid = game:GetService("RbxAnalyticsService"):GetClientId()
                if cid and cid ~= "" then hwid = "PC_" .. tostring(cid):gsub("%s+", "") end
            end
        end)
    end
    if (not hwid or hwid == "") and reqFn then
        pcall(function()
            local r = reqFn({ Url = "https://api.ipify.org", Method = "GET" })
            if type(r) == "table" and r.Body then
                local ip = tostring(r.Body):gsub("%s+", "")
                if #ip >= 7 and #ip <= 45 then hwid = "IP_" .. ip end
            end
        end)
    end
    local clean = tostring(hwid or "SLEEP_WEBLOG_DEV"):gsub("%s+", "")
    if #clean < 20 then clean = "SLEEP_" .. clean .. "_DEVICE_HWID_TOKEN" end
    return clean
end

local function validateKeyAuth(cleanKey, cleanHwid)
    local reqFn = getReqFn()
    if not reqFn then return false, nil, "ตัวรันนี้ไม่รองรับ HTTP Request", true end

    local function kaPost(bodyStr)
        for attempt = 1, 3 do
            local okR, res = pcall(reqFn, {
                Url = "https://keyauth.win/api/1.3/",
                Method = "POST",
                Headers = {
                    ["Content-Type"] = "application/x-www-form-urlencoded",
                    ["User-Agent"] = "KeyAuth-RobloxClient/1.0",
                },
                Body = bodyStr,
            })
            if okR and type(res) == "table" then
                local st = tonumber(res.StatusCode or res.status_code) or 200
                if st ~= 429 and st < 500 then
                    local okJ, dec = pcall(HttpService.JSONDecode, HttpService, tostring(res.Body or res.body or ""))
                    if okJ and type(dec) == "table" then return dec end
                end
            end
            if attempt < 3 then task.wait(2 * attempt + math.random()) end
        end
        return nil
    end

    local function urlEnc(s)
        return tostring(s or ""):gsub("([^%w%-_%.~])", function(c)
            return string.format("%%%02X", string.byte(c))
        end)
    end

    local function isTransient(low)
        return string.find(low, "session", 1, true)
            or string.find(low, "rate", 1, true)
            or string.find(low, "limit", 1, true)
            or string.find(low, "too many", 1, true)
            or string.find(low, "try again", 1, true)
            or string.find(low, "timeout", 1, true)
            or string.find(low, "cloudflare", 1, true)
    end

    local licData = nil
    for round = 1, 2 do
        local initData = kaPost("type=init&name=SLEEPSHOP&ownerid=VQwjh30Q0R&ver=1.0&hash=")
        if initData and initData.success and initData.sessionid then
            licData = kaPost(
                "type=license&key=" .. urlEnc(cleanKey)
                .. "&hwid=" .. urlEnc(cleanHwid)
                .. "&sessionid=" .. urlEnc(initData.sessionid)
                .. "&name=SLEEPSHOP&ownerid=VQwjh30Q0R"
            )
            if licData and licData.success then break end
            if licData and isTransient(string.lower(tostring(licData.message or ""))) and round < 2 then
                task.wait(2.5 + math.random())
            else
                break
            end
        elseif round < 2 then
            task.wait(2 + math.random())
        end
    end

    if not licData then
        return false, nil, "เชื่อมต่อ KeyAuth ไม่สำเร็จ กรุณาลองใหม่", true
    end
    if licData.success then
        local expTs, expText = 0, "Active"
        local info = type(licData.info) == "table" and licData.info or {}
        local subs = type(info.subscriptions) == "table" and info.subscriptions or nil
        if subs and type(subs[1]) == "table" and subs[1].expiry then
            local ts = tonumber(subs[1].expiry)
            if ts and ts > 0 and ts < 2147483647 then
                expTs = math.floor(ts)
                pcall(function() expText = os.date("%d/%m/%Y %H:%M", expTs) end)
            end
        end
        return true, { expTs = expTs, expText = expText }, nil, false
    end
    local raw = tostring(licData.message or "Invalid key")
    local low = string.lower(raw)
    if isTransient(low) then return false, nil, "KeyAuth สะดุดชั่วคราว (" .. raw .. ")", true end
    return false, nil, raw, false
end

local userKey = readUserKey()
if userKey == "" then
    _G.__SLEEP_WEBLOG_RUNNING = false
    notify("SLEEP WEBLOG", "กรุณาใส่คีย์ที่ (getgenv()).key = \"SLEEP-...\" ก่อนรัน!")
    return
end

local reqFn = getReqFn()
local cleanHwid = getCleanHwid(reqFn)
local okAuth, authInfo, errAuth = validateKeyAuth(userKey, cleanHwid)
if not okAuth then
    _G.__SLEEP_WEBLOG_RUNNING = false
    notify("SLEEP WEBLOG - REJECTED", tostring(errAuth or "คีย์ไม่ถูกต้องหรือหมดอายุ"))
    return
end

pcall(function()
    if typeof(writefile) == "function" then writefile("sleepshop_weblog_key.txt", userKey) end
end)
notify("SLEEP WEBLOG", "เชื่อมต่อเว็บ Dashboard สำเร็จ! (หมดอายุ: " .. tostring(authInfo.expText) .. ")")

-- เชื่อมต่อโมดูลเกม Anime Pixel Legends แบบ Read-Only (ไม่รบกวนบอทฟาร์มค่ายอื่น)
local Remotes = ReplicatedStorage:WaitForChild("Remotes", 30)
local Shared = ReplicatedStorage:WaitForChild("Shared", 30)
local ClientFolder = ReplicatedStorage:FindFirstChild("Client")
local _setId = setthreadidentity or setidentity or set_thread_identity
local _getId = getthreadidentity or getidentity or get_thread_identity

local function gameCall(fn, ...)
    if type(fn) ~= "function" then return false, nil end
    local oldId = _getId and _getId() or nil
    if _setId and oldId and oldId ~= 2 then pcall(_setId, 2) end
    local ok, a, b = pcall(fn, ...)
    if _setId and oldId and oldId ~= 2 then pcall(_setId, oldId) end
    return ok, a, b
end

local function optReq(mod)
    if not mod then return nil end
    local ok, r = gameCall(require, mod)
    return ok and r or nil
end

local Defs     = Shared and optReq(Shared:FindFirstChild("Defs"))
local Meta     = Shared and optReq(Shared:FindFirstChild("Meta"))
local PetsMod  = Shared and optReq(Shared:FindFirstChild("Pets"))
local EquipMod = Shared and optReq(Shared:FindFirstChild("Equip"))
local Assets   = ClientFolder and optReq(ClientFolder:FindFirstChild("Assets"))
local StateMod = ClientFolder and optReq(ClientFolder:FindFirstChild("State"))

local function getData()
    -- 1. วิธีหลัก: Client.State.Data() (ใช้ได้กับทุกตัวรัน 100%)
    if StateMod and type(StateMod.Data) == "function" then
        local okS, sd = pcall(StateMod.Data)
        if okS and type(sd) == "table" and type(rawget(sd, "owned")) == "table" then
            return sd
        end
    end
    -- 2. สำรอง: Remotes.GetData
    local rf = Remotes and Remotes:FindFirstChild("GetData")
    if rf then
        local ok, d = pcall(function() return rf:InvokeServer() end)
        if ok and type(d) == "table" and type(rawget(d, "owned")) == "table" then return d end
    end
    -- 3. สำรอง: getgc(true)
    if typeof(getgc) == "function" then
        local bestTbl, bestNow = nil, -1
        for _, v in ipairs(getgc(true)) do
            if type(v) == "table" and type(rawget(v, "team")) == "table" and type(rawget(v, "owned")) == "table" then
                local n = tonumber(rawget(v, "now")) or 0
                if n > bestNow then bestNow = n; bestTbl = v end
            end
        end
        if bestTbl then return bestTbl end
    end
    return nil
end

local function sumTbl(t)
    local s = 0
    if type(t) == "table" then
        for _, v in pairs(t) do s = s + (tonumber(v) or 0) end
    end
    return s
end

local function extractAssetNum(key)
    if not Assets or not key or key == "" then return "" end
    local raw = Assets[key]
    if type(raw) == "table" then raw = raw.idle or raw.img or raw.icon or raw[1] end
    if type(raw) == "string" then return raw:match("%d+") or "" end
    if type(raw) == "number" then return tostring(math.floor(raw)) end
    return ""
end

local function classifySecretGear(g)
    if type(g) ~= "table" then return nil end
    local s = string.lower(tostring(g.t or "") .. " " .. tostring(g.k or "") .. " " .. tostring(g.name or ""))
    if s:find("scythe", 1, true) or s:find("rb_twin", 1, true) then return "scythe" end
    if s:find("gun", 1, true) or s:find("maw", 1, true) then return "gun" end
    if s:find("staff", 1, true) or s:find("seven jewel", 1, true) or s:find("golem", 1, true) then return "staff" end
    if s:find("glacier_leash", 1, true) or s:find("glacier leash", 1, true) then return "leash" end
    return nil
end

local function getRarity(id, def)
    if id == "soulking" then return 6 end
    if id == "contractqueen" or id == "moonfang" or id == "herox" or id == "lioness" or id == "despair" then return 5 end
    return (type(def) == "table" and tonumber(def.r or def.rarity)) or 1
end

local function pushWebLog()
    if not reqFn then return end
    local data = getData()
    if not data then return end

    local chars = (Defs and type(Defs.Chars) == "table") and Defs.Chars or {}
    local totalCharsCount = 0
    for _ in pairs(chars) do totalCharsCount = totalCharsCount + 1 end

    local owned = type(data.owned) == "table" and data.owned or {}
    local dupes = type(data.dupes) == "table" and data.dupes or {}
    local lvTbl = type(data.lv) == "table" and data.lv or {}
    local evoTbl = type(data.evo) == "table" and data.evo or {}
    local awkTbl = type(data.awk) == "table" and data.awk or {}
    local team = type(data.team) == "table" and data.team or {}
    local teamSet = {}
    for i = 1, 4 do if team[i] then teamSet[team[i]] = true end end

    local ownedCnt = 0
    local rarities = { divine = 0, secret = 0, mythic = 0, legend = 0 }
    local allCharsArr, seenIds = {}, {}

    for id, has in pairs(owned) do
        if has then
            seenIds[id] = true
            ownedCnt = ownedCnt + 1
            local def = chars[id]
            local r = getRarity(id, def)
            if r >= 6 then rarities.divine = rarities.divine + 1
            elseif r == 5 then rarities.secret = rarities.secret + 1
            elseif r == 4 then rarities.mythic = rarities.mythic + 1
            elseif r == 3 then rarities.legend = rarities.legend + 1 end
            local dCnt = tonumber(dupes[id]) or 0
            local stCnt = tonumber((PetsMod and PetsMod.Eggs and select(2, pcall(PetsMod.Eggs, data, "sc_" .. id))) or 0) or 0
            local isEvo = evoTbl[id] == true
            local imgKey = (isEvo and type(def) == "table" and def.evo and def.evo ~= "") and def.evo or id
            table.insert(allCharsArr, {
                id = id, name = (type(def) == "table" and def.name) or id,
                lv = tonumber(lvTbl[id]) or 1, r = r,
                st = tonumber(awkTbl[id]) or (isEvo and 5 or math.min(5, dCnt)),
                cnt = dCnt + 1 + stCnt, tr = stCnt > 0 and stCnt or (r >= 5 and dCnt or 0),
                eq = teamSet[id] == true, evo = isEvo, aid = extractAssetNum(imgKey),
            })
        end
    end
    for _, scId in ipairs({ "soulking", "contractqueen", "moonfang", "herox", "lioness", "despair" }) do
        if not seenIds[scId] then
            local stCnt = tonumber((PetsMod and PetsMod.Eggs and select(2, pcall(PetsMod.Eggs, data, "sc_" .. scId))) or 0) or 0
            if stCnt > 0 then
                local def = chars[scId]
                table.insert(allCharsArr, {
                    id = scId, name = (type(def) == "table" and def.name) or scId,
                    lv = 1, r = getRarity(scId, def), st = 0, cnt = stCnt, tr = stCnt,
                    eq = false, evo = false, aid = extractAssetNum(scId),
                })
            end
        end
    end
    table.sort(allCharsArr, function(a, b)
        if a.r ~= b.r then return a.r > b.r end
        if a.eq ~= b.eq then return a.eq end
        return a.lv > b.lv
    end)

    local function targetCount(id)
        local sc = tonumber((PetsMod and PetsMod.Eggs and select(2, pcall(PetsMod.Eggs, data, "sc_" .. id))) or 0) or 0
        local ob = owned[id] and ((tonumber(dupes[id]) or 0) + 1) or 0
        return ob + sc
    end

    local teamArr = {}
    for i = 1, 4 do
        local id = team[i]
        if id then
            local def = chars[id]
            table.insert(teamArr, {
                id = id, name = (type(def) == "table" and def.name) or id,
                lv = tonumber(lvTbl[id]) or 1, rarity = getRarity(id, def), evo = evoTbl[id] == true,
            })
        end
    end

    local petTargets = { dragon = 0, queen = 0, tentails = 0, frostchimera = 0, mythic = 0 }
    local petsCount, eqPet, allPetsMap = 0, nil, {}
    for uid, p in pairs(type(data.petBag) == "table" and data.petBag or {}) do
        if type(p) == "table" then
            petsCount = petsCount + 1
            local pk = tostring(p.k or p.t or "")
            local pdef = (PetsMod and PetsMod.Def and select(2, gameCall(PetsMod.Def, pk))) or nil
            local pr = (type(pdef) == "table" and tonumber(pdef.rarity)) or 1
            local pn = (type(pdef) == "table" and pdef.name) or pk
            local pst = tonumber(p.st or p.stars) or 1
            local isEq = (data.petId and data.petId ~= "" and (p.id == data.petId or p.uid == data.petId or uid == data.petId)) == true
            local pl = string.lower(pk .. " " .. tostring(pn))
            if pk == "pet_dragon" or pl:find("wish dragon", 1, true) then petTargets.dragon = petTargets.dragon + 1
            elseif pk == "pet_queen" or pl:find("cursed queen", 1, true) then petTargets.queen = petTargets.queen + 1
            elseif pk == "pet_bj_ten" or pl:find("ten%-tail") or pl:find("tentail", 1, true) then petTargets.tentails = petTargets.tentails + 1
            elseif pk == "frost_chimera" or pl:find("frost chimera", 1, true) then petTargets.frostchimera = petTargets.frostchimera + 1
            elseif pr == 4 then petTargets.mythic = petTargets.mythic + 1 end
            if isEq then eqPet = { key = pk, name = pn, rarity = pr, stars = pst, shiny = p.sh == true } end
            local gk = pk .. "_" .. tostring(pst)
            if not allPetsMap[gk] then
                allPetsMap[gk] = { id = pk, name = pn, r = pr, st = pst, sh = p.sh == true, cnt = 0, eq = false, aid = extractAssetNum((type(pdef) == "table" and (pdef.img or pdef.icon)) or pk) }
            end
            allPetsMap[gk].cnt = allPetsMap[gk].cnt + 1
            if isEq then allPetsMap[gk].eq = true end
        end
    end
    local allPetsArr = {}
    for _, v in pairs(allPetsMap) do table.insert(allPetsArr, v) end
    table.sort(allPetsArr, function(a, b) if a.r ~= b.r then return a.r > b.r end return a.st > b.st end)

    local gearCount, secretGear, allGearMap = 0, { scythe = 0, gun = 0, staff = 0, leash = 0, total = 0 }, {}
    for gUid, g in pairs(type(data.gear) == "table" and data.gear or {}) do
        if type(g) == "table" then
            gearCount = gearCount + 1
            local sg = classifySecretGear(g)
            if sg then
                secretGear.total = secretGear.total + 1
                secretGear[sg] = (secretGear[sg] or 0) + 1
            end
            local gk = tostring(g.t or g.k or g.id or "")
            local gdef = (EquipMod and type(EquipMod.Def) == "function" and select(2, pcall(EquipMod.Def, gk))) or nil
            local gn = tostring((type(gdef) == "table" and gdef.name) or g.name or gk)
            local gr = tonumber(g.r) or (type(gdef) == "table" and tonumber(gdef.r or gdef.rarity)) or 1
            if sg then gr = math.max(gr, 5) end
            local ggk = gk .. "_" .. tostring(gr) .. "_" .. tostring(tonumber(g.l or g.lv) or 0)
            if not allGearMap[ggk] then
                allGearMap[ggk] = { id = gk, name = gn, r = gr, lv = tonumber(g.l or g.lv) or 0, cnt = 0, eq = false, sg = sg or "", aid = extractAssetNum(gk) }
            end
            allGearMap[ggk].cnt = allGearMap[ggk].cnt + 1
        end
    end
    local allGearArr = {}
    for _, v in pairs(allGearMap) do table.insert(allGearArr, v) end

    local pwr = 0
    if Meta and type(Meta.TeamPower) == "function" then
        local okP, pv = gameCall(Meta.TeamPower, data)
        if okP and tonumber(pv) then pwr = math.floor(tonumber(pv)) end
    end

    local payload = {
        game = "APL",
        licenseKey = userKey,
        machineName = MACHINE_NAME,
        username = LocalPlayer.Name,
        displayName = LocalPlayer.DisplayName,
        userId = LocalPlayer.UserId,
        level = tonumber(data.level) or 1,
        gems = tonumber(data.gems) or 0,
        paidGems = tonumber(data.paidGems) or 0,
        ore = tonumber(data.ore) or 0,
        crestTokens = tonumber(data.crestTokens) or 0,
        bestWave = tonumber(data.best) or 0,
        teamPower = pwr,
        currentPlace = "WEB LOG ACTIVE",
        extra = {
            rolls = tonumber(data.rolls) or 0,
            ownedCount = ownedCnt,
            totalChars = totalCharsCount,
            scrolls = { total = sumTbl(data.scrolls) },
            frags = sumTbl(data.frags),
            petEggs = tonumber((PetsMod and PetsMod.Eggs and select(2, pcall(PetsMod.Eggs, data, "egg"))) or data.petEggs) or 0,
            beastEggs = tonumber((PetsMod and PetsMod.Eggs and select(2, pcall(PetsMod.Eggs, data, "beast"))) or data.beastEggs) or 0,
            winterEggs = math.max(tonumber((PetsMod and PetsMod.Eggs and select(2, pcall(PetsMod.Eggs, data, "winter_egg"))) or 0) or 0, tonumber(data.winterEggs) or 0),
            frostShards = (type(data.pixelmas) == "table" and tonumber(data.pixelmas.shards)) or 0,
            elemKeys = tonumber((PetsMod and PetsMod.Eggs and select(2, pcall(PetsMod.Eggs, data, "ekey"))) or data.elemKeys) or 0,
            petsCount = petsCount,
            tenTails = petTargets.tentails,
            petTargets = petTargets,
            gearCount = gearCount,
            secretGear = secretGear,
            targets = {
                soulking = targetCount("soulking"),
                contractqueen = targetCount("contractqueen"),
                moonfang = targetCount("moonfang"),
                herox = targetCount("herox"),
                lioness = targetCount("lioness"),
            },
            rarities = rarities,
            team = teamArr,
            pet = eqPet,
            chars = allCharsArr,
            petsList = allPetsArr,
            gearList = allGearArr,
            machineName = MACHINE_NAME,
        },
    }

    local okEnc, body = pcall(HttpService.JSONEncode, HttpService, payload)
    if okEnc and type(body) == "string" then
        pcall(reqFn, {
            Url = WEB_URL,
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = body,
        })
    end
end

-- ส่งทันทีรอบแรก แล้วส่งซ้ำทุก INTERVAL วินาที (เช็กหมดอายุคีย์อัตโนมัติ)
task.spawn(function()
    while _G.__SLEEP_WEBLOG_RUNNING do
        if authInfo.expTs and authInfo.expTs > 0 and os.time() >= authInfo.expTs then
            _G.__SLEEP_WEBLOG_RUNNING = false
            notify("SLEEP WEBLOG", "License Key หมดอายุแล้ว กรุณาต่ออายุที่ร้าน Sleep HUB")
            break
        end
        pcall(pushWebLog)
        task.wait(INTERVAL)
    end
end)
