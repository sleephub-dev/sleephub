--// ====================================================================
--// ANIME PIXEL LEGENDS - SLEEP HUB (FULL APL_Config + LIGHTWEIGHT UI)
--// ====================================================================
if not game:IsLoaded() then game.Loaded:Wait() end

local defaultTodo = {
    ["Summon"]         = true,  -- สุ่ม 10 ครั้งทุกครั้งที่เพชรพอ + สุ่มตั๋วฟรีรายวันทุกวัน
    ["Best Team"]      = true,  -- จัดทีม 4 ตัวตามเมต้า (DPS + Synergy + Healer/Tank)
    ["Upgrade Heroes"] = true,  -- ใช้ตัวซ้ำอัพเกรด (Awaken/Evolve) + อัปเลเวลสมดุลทั้ง 4 ตัวด้วย XP Scroll
    ["Story"]          = true,  -- ไล่เคลียร์ Story ครบทุกความยาก (Normal -> Hard -> Nightmare -> Abyss + เก็บ 3 ดาว) ถ้าไม่ผ่านจะถอยไปฟาร์มปั้นทีมแล้วกลับมาลุยใหม่!
    ["Boss Rush"]      = true,  -- เข้าทุก 1 ชม. เมื่อพลังทีมถึงเกณฑ์ (ฟาร์มไข่แดง Beast Eggs)
    ["Elemental Rush"] = true,  -- ลง Elemental Rush เมื่อมี Elemental Key เกินจำนวนที่ตั้งดองไว้ (ElemKeyReserve)
    ["Raid"]           = true,  -- วนลง Raid ครบ 3 บอส (ฟาร์มเคียว Fused Devil Scythe + ปืน Gun Devil's Maw + คทา Staff of Seven Jewels)
    ["World Boss"]     = true,  -- ตีบอสโลกทุกครั้งที่เกิด + เปิดถุงบอสโลก
    ["Pets"]           = true,  -- ฟักไข่, ใส่ตัวที่ดีที่สุดตามเมต้า, ขายตัวซ้ำ
    ["Gear"]           = true,  -- ใส่อุปกรณ์ตรงสายให้ทีม + ย่อยอุปกรณ์กาก (ล็อกห้ามย่อยอาวุธ Secret/Mythic เด็ดขาด)
    ["Upgrade Gear"]   = true,  -- อัปอุปกรณ์ที่ทีมใส่อยู่แบบฉลาด (เฉพาะระดับ Epic+ ไม่เปลืองกับของกาก)
    ["Guild"]          = true,  -- รับของกิลด์ + ตีบอสกิลด์ + เคลมเควสกิลด์ (ปั๊ม Guild Tokens)
    ["Token Shop"]     = true,  -- ใช้ Guild Tokens ไล่ซื้อ Elemental Key (สูงสุด 10/วัน) > Pet Egg > Mythic Token
    ["Claim Rewards"]  = true,  -- รายวัน, เควส, ภารกิจ, ความสำเร็จ, Index, ออฟไลน์
    ["Bond"]           = true,  -- สลับ Focus ตัวที่ Bond < Lv.8 อัตโนมัติ (ปั๊มเพชรฟรี 45,000/ตัว)
    ["Ramen"]          = true,  -- กินอาหารบัฟ +ATK/HP ก่อนลง Boss/Raid และ +GEMS ตอนฟาร์มปกติ
    ["Tavern"]         = true,  -- เคลมและส่งทีมลงภารกิจ Tavern อัตโนมัติ (เลือกภารกิจรางวัลสูงสุดก่อน)
    ["Crest"]          = true,  -- สุ่ม Crest ตรงสาย (ATK/CRIT/SPD สำหรับ DPS, HP/DEF สำหรับ Tank/Healer)
    ["Krampus"]        = false, -- ลงเรดอีเวนต์ Pixelmas (Krampus) หา Frost Shards + อาวุธ Secret Glacier Leash!
    ["Pixelmas"]       = true,  -- เคลมเควสรายวัน Pixelmas + หมุนคริสตัลหา Frost Chimera / Winter Egg อัตโนมัติ
}
local defaultCfg = {
    MetaTeam              = true,   -- จัดทีมตามเมต้า (มี Healer/Reviver + Synergy ช่วยผ่าน Boss Rush/Raid/Elem Rush)
    TeamPreset            = "Meta", -- "Meta" = 2 DPS + Tank/Supp + Healer | "Fighter4" = ไฟเตอร์ 4 ตัวล้วน (ตีไวสุด!) | "Power" = พลังสูงสุด 4 ตัว
    HatchBeastEggs        = false,  -- false = ดองไข่แดง Beast Eggs ไว้ขายเป็นฟอง | true = ฟักหา Ten-Tails
    HatchWinterEggs       = false,  -- false = ดอง Winter Eggs ไว้ขาย/เทรด | true = ฟักหา Frost Chimera / Aurora Wolf
    PixelmasCrystal       = true,   -- true = หมุนคริสตัล Pixelmas อัตโนมัติเมื่อ Frost Shards พอ (ลุ้น Frost Chimera & Winter Egg)
    KrampusDiff           = 0,      -- 0 = ออโต้ระดับสูงสุดที่พลังถึง (1=Normal 35K, 2=Nightmare 81K, 3=Abyss 158K)
    ElemKeyReserve        = 9999,   -- จำนวน Elemental Key ที่จะดองไว้ขาย (ตั้ง 9999 = ไม่ใช้ลงดัน เก็บขายหมด | ตั้ง 0 = ใช้ลง Elemental Rush)
    RaidBosses            = "All",  -- "All" = วนตีครบ 3 บอส (Twin Devils เคียว / Gun Devil ปืน / Siege Golem คทา) หรือเจาะจงเช่น { "Twin Devils", "Gun Devil" }
    RaidMinDiff           = 2,      -- ระดับ Raid ขั้นต่ำที่จะเข้า (1=NORMAL, 2=NIGHTMARE 0.02%, 3=ABYSS 0.03% — ตั้ง 2 เพื่อช่วงต้นเกมฟาร์ม Infinite/Story ปั๊มเพชร+เวลก่อน!)
    GuildShopPriority     = { "ekey", "egg", "mtoken", "crest", "scroll" }, -- ลำดับซื้อของใน Guild Shop (ekey = Elemental Key ก่อน!)
    ProtectTradeableDupes = true,   -- เก็บตัวซ้ำ Secret/Divine ไว้ขาย (จะใช้เฉพาะตัวแรกตอนยังไม่ได้ Evolve)
    UpgradeGearMinRarity  = 2,      -- อัปอุปกรณ์เฉพาะระดับนี้ขึ้นไป (2=Epic, 3=Legendary, 4=Mythic)
    UpgradeGearMaxLevel   = 10,     -- อัปอุปกรณ์สูงสุดชิ้นละกี่เวล (กันดูดเพชรเกินไป)
    ModePowerMargin       = 1.05,   -- ต้องมีพลังทีมอย่างน้อย 105% ของที่ด่านแนะนำก่อนเข้า Boss Rush/Raid/Elem Rush
    StoryMaxDiff          = 4,      -- ไล่เล่น Story สูงสุดถึงระดับไหน (1=NORMAL, 2=HARD, 3=NIGHTMARE, 4=ABYSS)
    StorySweep3Stars      = true,   -- กลับไปเก็บ 3 ดาวด่านที่ยังไม่เต็มเมื่อพลังเกินด่าน +35% (เก็บเพชร + Pet Egg ฟรี!)
    StoryPowerMargin      = 1.05,   -- พลังทีมต้องได้อย่างน้อย 105% ของที่ด่าน Story แนะนำก่อนเข้าตี
    StoryFailCooldown     = 600,    -- ถ้าด่านไหนตีไม่ผ่าน พักด่านนั้น 10 นาที (หรือปลดทันทีเมื่อพลังทีมโตขึ้น +8%) แล้วถอยไปฟาร์ม/สุ่มตัว!
    CrestStopRarity       = 4,      -- หยุดสุ่ม Crest เมื่อตัวในทีมได้ระดับนี้ขึ้นไป (4 = Mythic, 5 = Secret)
    GemReserve            = 0,      -- เก็บเพชรไว้ไม่ใช้กี่เม็ด
    SalvageGear           = "Common",
    SalvageMaxGrade       = "All", -- "All" = ย่อยทุกเกรด | "A" = ย่อย D/C/B/A (เก็บ S/S+) | "B" = ย่อย D/C/B | "C" = ย่อย D/C | "D" = ย่อยเฉพาะ D
    SellSparePets         = true,
    AutoRedeemBuiltinCodes = true,  -- ใส่โค้ดฟรี Lv.1–55 อัตโนมัติ (รับฟรีรวม 1.5M Gems + 320K Ore + 3,900 Crests!)
    Codes                 = {},     -- โค้ดเสริมที่อยากใส่เพิ่มเอง
    AutoSpeed2x           = true,
    PotatoMode            = true,
    AntiAFK               = true,
    AutoReconnect         = true,
    LoopDelay             = 1.2,
    WebDashboard          = {
        Enabled     = true,
        Url         = "https://dashboard.sleephub.workers.dev/api/log", -- ลิงก์เว็บ Sleep HUB (ต้องลงท้ายด้วย /api/log)
        LicenseKey  = "",                                               -- ใส่คีย์ Sleep HUB ที่ getgenv().key หรือไฟล์ sleepshop_key.txt
        MachineName = "PC-01",
        Interval    = 60,                                               -- ส่งอัปเดตเข้าเว็บทุก 60 วินาที (ประหยัดโควต้า Cloudflare D1 ฟรี)
    },
    AutoTrade             = {
        Enabled           = false,                                                  -- true = เปิดโหมด Auto Trade ข้ามเซิร์ฟอัตโนมัติ
        Role              = "Sender",                                               -- "Sender" (ไอดีไก่ส่งของ) หรือ "Receiver" (ไอดีหลักรอรับของ)
        ReceiverName      = "",                                                     -- ชื่อ Roblox ของตัวรับ (สำหรับ Sender เช่น "sleepx2yz05")
        AllowedSenders    = {},                                                     -- สำหรับ Receiver: {} = รับทุกคน | หรือระบุ { "sleeotes111", "bot2" }
        AutoTeleport      = true,                                                   -- อยู่คนละเซิร์ฟ -> วาร์ปตามเข้าเซิร์ฟตัวรับอัตโนมัติ (Cross-Server)
        HopAfterTrade     = true,                                                   -- true = ส่งของเสร็จหมดแล้ววาร์ปย้ายเซิร์ฟคืนที่ว่างให้จอถัดไป (เหมาะสำหรับ 30+ จอ!)
        AutoFindLowServer = true,                                                   -- สำหรับ Receiver: ถ้าคนในห้องใกล้เต็ม (>= 21/24) จะย้ายไปเซิร์ฟคนน้อยอัตโนมัติ
        MaxConcurrent     = 1,                                                      -- จำนวนจอไก่ที่ให้เข้าคิวเทรดพร้อมกัน (แนะนำ 1 สำหรับเปิด 30+ จอ)
        BeaconUrl         = "https://dashboard.sleephub.workers.dev/api/trade/beacon", -- ลิงก์ Beacon หา JobId ข้ามเซิร์ฟ
        QueueUrl          = "https://dashboard.sleephub.workers.dev/api/trade/queue",  -- ลิงก์ระบบต่อคิวเทรด
        LoaderUrl         = "https://raw.githubusercontent.com/sleephub-dev/sleephub/main/apl.lua", -- ลิงก์โหลดสคริปต์อัตโนมัติหลังวาร์ปข้ามเซิร์ฟ
        CheckInterval     = 20,                                                     -- เช็คของ / ส่ง Beacon ทุกกี่วินาที
        MaxSlotsPerRun    = 8,                                                      -- จำนวนรายการสูงสุดต่อ 1 รอบเทรด
        Items          = {
            SecretUnits  = true,  -- ส่งตัวลับ Tradeable (Soul King, Moon Fang, Hero X, Lioness, Despair)
            BeastEggs    = true,  -- ส่งไข่แดง Beast Eggs
            WinterEggs   = true,  -- ส่งไข่ฤดูหนาว Winter Eggs (Pixelmas)
            ElemKeys     = true,  -- ส่งกุญแจ Elemental Keys
            PetEggs      = false, -- ส่งไข่สัตว์เลี้ยงธรรมดา Pet Eggs
            LootBags     = false, -- ส่งถุงบอส World Boss / Guild Boss
            MythicTokens = false, -- ส่ง Mythic Tokens
            SecretGear   = true,  -- ส่งอาวุธ Secret (เคียว/ปืน/คทา ที่ไม่ได้ใส่อยู่)
            MythicGear   = false, -- ส่งเกียร์ Mythic (ที่ไม่ได้ใส่อยู่)
            RarePets     = true,  -- ส่งสัตว์เลี้ยง Secret/Divine (Wish Dragon, Cursed Queen, Ten-Tails ที่ไม่ได้ใส่อยู่)
            MinPetRarity = 5,     -- ระดับสัตว์เลี้ยงขั้นต่ำที่จะส่ง (4=Mythic, 5=Secret, 6=Divine)
        },
        MinTrigger     = {
            AnySecretUnit = true, -- มีตัวลับ Tradeable >= 1 ตัว -> วาร์ปส่งทันที
            AnySecretGear = true, -- มีอาวุธ Secret >= 1 ชิ้น -> วาร์ปส่งทันที
            AnyRarePet    = true, -- มีสัตว์เลี้ยง Secret/Divine >= 1 ตัว -> วาร์ปส่งทันที
            BeastEggs     = 1,    -- มีไข่แดง >= กี่ฟองถึงจะวาร์ปส่ง (0 = ปิดเงื่อนไขนี้)
            WinterEggs    = 1,    -- มีไข่ Winter >= กี่ฟองถึงจะวาร์ปส่ง (0 = ปิดเงื่อนไขนี้)
            ElemKeys      = 5,    -- มีกุญแจ >= กี่ดอกถึงจะวาร์ปส่ง (0 = ปิดเงื่อนไขนี้)
            PetEggs       = 0,    -- มีไข่ธรรมดา >= กี่ฟองถึงจะวาร์ปส่ง (0 = ปิดเงื่อนไขนี้)
        },
    },
}

getgenv().APL_Config = getgenv().APL_Config or {}
local cfg = getgenv().APL_Config
cfg.Todo = cfg.Todo or {}
for k, v in pairs(defaultTodo) do
    if cfg.Todo[k] == nil then cfg.Todo[k] = v end
end
for k, v in pairs(defaultCfg) do
    if cfg[k] == nil then cfg[k] = v end
end
cfg.WebDashboard = type(cfg.WebDashboard) == "table" and cfg.WebDashboard or {}
for k, v in pairs(defaultCfg.WebDashboard) do
    if cfg.WebDashboard[k] == nil then cfg.WebDashboard[k] = v end
end
cfg.AutoTrade = type(cfg.AutoTrade) == "table" and cfg.AutoTrade or {}
for k, v in pairs(defaultCfg.AutoTrade) do
    if cfg.AutoTrade[k] == nil then
        cfg.AutoTrade[k] = v
    elseif type(v) == "table" and type(cfg.AutoTrade[k]) == "table" then
        for sk, sv in pairs(v) do
            if cfg.AutoTrade[k][sk] == nil then cfg.AutoTrade[k][sk] = sv end
        end
    end
end

-- รองรับรูปแบบ getgenv().Config สไตล์เดียวกับสคริปต์ไก่ตัน AA (ลูกค้าใส่แค่คีย์ + Config แล้วรัน loader.lua ได้เลย!)
if type(getgenv().Config) == "table" then
    local uc = getgenv().Config
    if type(uc.MachineName) == "string" and uc.MachineName ~= "" then
        cfg.WebDashboard.MachineName = uc.MachineName
    end
    if type(uc.Farm) == "table" then
        if uc.Farm.Story ~= nil then cfg.Todo["Story"] = uc.Farm.Story end
        if uc.Farm.BossRush ~= nil then cfg.Todo["Boss Rush"] = uc.Farm.BossRush end
        if uc.Farm.Raid ~= nil then cfg.Todo["Raid"] = uc.Farm.Raid end
        if uc.Farm.WorldBoss ~= nil then cfg.Todo["World Boss"] = uc.Farm.WorldBoss end
        if uc.Farm.ElementalRush ~= nil then cfg.Todo["Elemental Rush"] = uc.Farm.ElementalRush end
        if uc.Farm.RaidMinDiff ~= nil then cfg.RaidMinDiff = tonumber(uc.Farm.RaidMinDiff) or cfg.RaidMinDiff end
        if uc.Farm.RaidMaxDiff ~= nil then cfg.RaidMaxDiff = tonumber(uc.Farm.RaidMaxDiff) or cfg.RaidMaxDiff end
        if uc.Farm.BossRushStopAt ~= nil then cfg.BossRushStopAt = tonumber(uc.Farm.BossRushStopAt) or 0 end
        if uc.Farm.KrampusRaid ~= nil then cfg.Todo["Krampus"] = uc.Farm.KrampusRaid == true end
        if uc.Farm.KrampusDiff ~= nil then cfg.KrampusDiff = tonumber(uc.Farm.KrampusDiff) or 0 end
        if type(uc.Farm.RaidBosses) == "table" then cfg.RaidBosses = uc.Farm.RaidBosses end
        if uc.Farm.StoryMaxDiff ~= nil then cfg.StoryMaxDiff = tonumber(uc.Farm.StoryMaxDiff) or cfg.StoryMaxDiff end
        if uc.Farm.AutoSpeed2x ~= nil then cfg.AutoSpeed2x = uc.Farm.AutoSpeed2x == true end
    end
    if type(uc.Summon) == "table" then
        if uc.Summon.Enabled ~= nil then cfg.Todo["Summon"] = uc.Summon.Enabled == true end
        if uc.Summon.GemReserve ~= nil then cfg.GemReserve = tonumber(uc.Summon.GemReserve) or 0 end
        if type(uc.Summon.Banner) == "string" and uc.Summon.Banner ~= "" then cfg.SummonBanner = uc.Summon.Banner end
    end
    if type(uc.Team) == "table" then
        if uc.Team.BestTeam ~= nil then cfg.Todo["Best Team"] = uc.Team.BestTeam == true end
        if uc.Team.UpgradeHeroes ~= nil then cfg.Todo["Upgrade Heroes"] = uc.Team.UpgradeHeroes == true end
        if uc.Team.AutoCrest ~= nil then cfg.Todo["Crest"] = uc.Team.AutoCrest == true end
        if uc.Team.AutoBond ~= nil then cfg.Todo["Bond"] = uc.Team.AutoBond == true end
        if type(uc.Team.TeamPreset) == "string" and uc.Team.TeamPreset ~= "" then
            cfg.TeamPreset = uc.Team.TeamPreset
        elseif type(uc.Team.Preset) == "string" and uc.Team.Preset ~= "" then
            cfg.TeamPreset = uc.Team.Preset
        elseif uc.Team.Fighter4 == true then
            cfg.TeamPreset = "Fighter4"
        end
    end
    if type(uc.PetsAndGear) == "table" then
        if uc.PetsAndGear.AutoPets ~= nil then cfg.Todo["Pets"] = uc.PetsAndGear.AutoPets == true end
        if uc.PetsAndGear.HatchBeastEggs ~= nil then cfg.HatchBeastEggs = uc.PetsAndGear.HatchBeastEggs == true end
        if uc.PetsAndGear.HatchWinterEggs ~= nil then cfg.HatchWinterEggs = uc.PetsAndGear.HatchWinterEggs == true end
        if uc.PetsAndGear.SellSparePets ~= nil then cfg.SellSparePets = uc.PetsAndGear.SellSparePets == true end
        if uc.PetsAndGear.AutoGear ~= nil then cfg.Todo["Gear"] = uc.PetsAndGear.AutoGear == true end
        if uc.PetsAndGear.UpgradeGear ~= nil then cfg.Todo["Upgrade Gear"] = uc.PetsAndGear.UpgradeGear == true end
        if uc.PetsAndGear.SalvageGear ~= nil then cfg.SalvageGear = tostring(uc.PetsAndGear.SalvageGear) end
        if uc.PetsAndGear.SalvageMaxGrade ~= nil then cfg.SalvageMaxGrade = tostring(uc.PetsAndGear.SalvageMaxGrade) end
        if uc.PetsAndGear.ElemKeyReserve ~= nil then cfg.ElemKeyReserve = tonumber(uc.PetsAndGear.ElemKeyReserve) or cfg.ElemKeyReserve end
    end
    if type(uc.Rewards) == "table" then
        if uc.Rewards.ClaimRewards ~= nil then cfg.Todo["Claim Rewards"] = uc.Rewards.ClaimRewards == true end
        if uc.Rewards.Guild ~= nil then cfg.Todo["Guild"] = uc.Rewards.Guild == true end
        if uc.Rewards.TokenShop ~= nil then cfg.Todo["Token Shop"] = uc.Rewards.TokenShop == true end
        if uc.Rewards.Ramen ~= nil then cfg.Todo["Ramen"] = uc.Rewards.Ramen == true end
        if uc.Rewards.Tavern ~= nil then cfg.Todo["Tavern"] = uc.Rewards.Tavern == true end
        if uc.Rewards.Pixelmas ~= nil then cfg.Todo["Pixelmas"] = uc.Rewards.Pixelmas == true end
        if uc.Rewards.PixelmasCrystal ~= nil then cfg.PixelmasCrystal = uc.Rewards.PixelmasCrystal == true end
        if type(uc.Rewards.Codes) == "table" and #uc.Rewards.Codes > 0 then cfg.Codes = uc.Rewards.Codes end
    end
    if type(uc.AutoTrade) == "table" then
        for k, v in pairs(uc.AutoTrade) do
            if type(v) == "table" and type(cfg.AutoTrade[k]) == "table" then
                for sk, sv in pairs(v) do cfg.AutoTrade[k][sk] = sv end
            else
                cfg.AutoTrade[k] = v
            end
        end
    end
    if type(uc.Potato) == "table" then
        if uc.Potato.LowGraphics ~= nil then cfg.PotatoMode = uc.Potato.LowGraphics == true end
        if uc.Potato.AutoReconnect ~= nil then cfg.AutoReconnect = uc.Potato.AutoReconnect == true end
        if uc.Potato.AntiAFK ~= nil then cfg.AntiAFK = uc.Potato.AntiAFK == true end
        if tonumber(uc.Potato.FPS) and tonumber(uc.Potato.FPS) > 0 then
            pcall(function()
                if typeof(setfpscap) == "function" then setfpscap(tonumber(uc.Potato.FPS)) end
            end)
        end
        if uc.Potato.NoRender == true then
            pcall(function() game:GetService("RunService"):Set3dRenderingEnabled(false) end)
        end
    end

    -- ใช้ Preset Mode เป็นค่าเริ่มต้น แต่ให้ค่าที่ลูกค้าตั้งเองใน Farm/Summon มีผลทับได้จริง!
    local uf = type(uc.Farm) == "table" and uc.Farm or {}
    local us = type(uc.Summon) == "table" and uc.Summon or {}
    local up = type(uc.PetsAndGear) == "table" and uc.PetsAndGear or {}
    local ut = type(uc.Team) == "table" and uc.Team or {}
    local modeKey = string.lower(tostring(uc.Mode or "all")):gsub("[%s_%-]+", "")
    if modeKey == "kaneki" or modeKey == "fastkaneki" or modeKey == "fighter4" or modeKey == "fastsummon" then
        cfg.ModeName = "KANEKI FAST FARM"
        if us.Enabled == nil then cfg.Todo["Summon"] = true end
        if us.Banner == nil then cfg.SummonBanner = "Limited" end
        if ut.TeamPreset == nil and ut.Preset == nil and ut.Fighter4 == nil then cfg.TeamPreset = "Fighter4" end
        if up.AutoGear == nil then cfg.Todo["Gear"] = false end
        if up.UpgradeGear == nil then cfg.Todo["Upgrade Gear"] = false end
        if uf.Raid == nil then cfg.Todo["Raid"] = false end
        if uf.ElementalRush == nil then cfg.Todo["Elemental Rush"] = false end
        if uf.BossRush == nil then cfg.Todo["Boss Rush"] = true end
        if uf.BossRushStopAt == nil then cfg.BossRushStopAt = 9 end
        if uf.Story == nil then cfg.Todo["Story"] = true end
        if uf.WorldBoss == nil then cfg.Todo["World Boss"] = true end
    elseif modeKey == "secret" or modeKey == "secrethunter" or modeKey == "summon" then
        cfg.ModeName = "SECRET HUNTER"
        if us.Enabled == nil then cfg.Todo["Summon"] = true end
        if uf.BossRush == nil then cfg.Todo["Boss Rush"] = false end
        if uf.Raid == nil then cfg.Todo["Raid"] = false end
        if uf.ElementalRush == nil then cfg.Todo["Elemental Rush"] = false end
        if up.UpgradeGear == nil then cfg.Todo["Upgrade Gear"] = false end
    elseif modeKey == "egg" or modeKey == "egghunter" or modeKey == "bossrush" then
        cfg.ModeName = "EGG HUNTER"
        if uf.BossRush == nil then cfg.Todo["Boss Rush"] = true end
        if uf.Story == nil then cfg.Todo["Story"] = true end
        cfg.Todo["Guild"] = cfg.Todo["Guild"] ~= false
        cfg.Todo["Token Shop"] = cfg.Todo["Token Shop"] ~= false
        if uf.Raid == nil then cfg.Todo["Raid"] = false end
        if uf.ElementalRush == nil then cfg.Todo["Elemental Rush"] = false end
        cfg.StorySweep3Stars = true
    elseif modeKey == "gem" or modeKey == "gems" or modeKey == "gemfarm" then
        cfg.ModeName = "GEM FARMER"
        if us.Enabled == nil then cfg.Todo["Summon"] = false end
        if up.UpgradeGear == nil then cfg.Todo["Upgrade Gear"] = false end
        if uf.Story == nil then cfg.Todo["Story"] = false end
        if uf.ElementalRush == nil then cfg.Todo["Elemental Rush"] = false end
        if uf.BossRush == nil then cfg.Todo["Boss Rush"] = true end
        if uf.Raid == nil then cfg.Todo["Raid"] = true end
        if uf.RaidMinDiff == nil then cfg.RaidMinDiff = 1 end
        if uf.RaidMaxDiff == nil then cfg.RaidMaxDiff = 1 end
        if uf.BossRushStopAt == nil then cfg.BossRushStopAt = 9 end
    elseif modeKey == "pixelmas" or modeKey == "event" or modeKey == "krampus" or modeKey == "christmas" then
        cfg.ModeName = "PIXELMAS EVENT"
        if uf.KrampusRaid == nil then cfg.Todo["Krampus"] = true end
        if uf.Story == nil then cfg.Todo["Story"] = false end
        if uf.BossRush == nil then cfg.Todo["Boss Rush"] = false end
        if uf.Raid == nil then cfg.Todo["Raid"] = false end
        if uf.ElementalRush == nil then cfg.Todo["Elemental Rush"] = false end
        if uf.WorldBoss == nil then cfg.Todo["World Boss"] = true end
    elseif modeKey == "raid" or modeKey == "raidhunter" or modeKey == "raids" then
        cfg.ModeName = "RAID HUNTER"
        if uf.Raid == nil then cfg.Todo["Raid"] = true end
        if uf.Story == nil then cfg.Todo["Story"] = false end
        if uf.BossRush == nil then cfg.Todo["Boss Rush"] = false end
        if uf.ElementalRush == nil then cfg.Todo["Elemental Rush"] = false end
        if uf.RaidMinDiff == nil then
            cfg.RaidMinDiff = 1 -- ยอมให้ลงตั้งแต่ Normal ถ้าระดับสูงกว่ายังไม่ถึงเกณฑ์
        end
    else
        cfg.ModeName = "ALL-IN-ONE"
    end
end

if type(getgenv().key) == "string" and getgenv().key ~= "" then
    cfg.WebDashboard.LicenseKey = getgenv().key
end
if type(getgenv().machine) == "string" and getgenv().machine ~= "" then
    cfg.WebDashboard.MachineName = getgenv().machine
end
local todo = cfg.Todo

--// ====================================================================
--// 0. ANTI-TAMPER + KEYAUTH LICENSE + EXPIRY WATCHDOG (SAME AS AA)
--// ====================================================================
local licenseState = {
    valid = false,
    key = "",
    hwid = "",
    expiryText = "ตลอดชีพ (Lifetime)",
    expiryTs = 0,
    isMaster = false,
    lastOnlineCheck = 0,
}

local function AntiTamperCheck()
    if typeof(hookfunction) == "function" or typeof(replaceclosure) == "function" then
        local testFunc = function() return "sleephub_integrity_ok" end
        local isHooked = false
        pcall(function()
            if typeof(iscclosure) == "function" and iscclosure(testFunc) then
                isHooked = true
            end
        end)
        if isHooked then
            warn("[SECURITY] ตรวจพบการดัดแปลงหน่วยความจำระบบ!")
            return false
        end
    end
    pcall(function()
        local cg = game:GetService("CoreGui")
        local lp = game:GetService("Players").LocalPlayer
        local pg = lp and lp:FindFirstChild("PlayerGui")
        for _, name in ipairs({ "HttpSpy", "SimpleSpy", "Dex", "DarkDex", "Hydroxide" }) do
            if (cg and cg:FindFirstChild(name)) or (pg and pg:FindFirstChild(name)) then
                warn("[SECURITY] ตรวจพบเครื่องมือดักจับข้อมูล (" .. name .. ") กรุณาปิดก่อนใช้งาน!")
            end
        end
    end)
    return true
end

local function kaNotifyGlobal(title, msg)
    warn("[SLEEP HUB KEY] " .. tostring(title) .. ": " .. tostring(msg))
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", { Title = title, Text = msg, Duration = 10 })
    end)
end

local function kaGetReqFn()
    return (type(syn) == "table" and typeof(syn.request) == "function" and syn.request)
        or (type(http) == "table" and typeof(http.request) == "function" and http.request)
        or (typeof(http_request) == "function" and http_request)
        or (typeof(request) == "function" and request)
        or (type(fluxus) == "table" and typeof(fluxus.request) == "function" and fluxus.request)
end

local function kaOnlineValidate(cleanKey, cleanHwid)
    local reqFnKA = kaGetReqFn()
    if not reqFnKA then return false, nil, "ตัวรันนี้ไม่รองรับ HTTP Request สำหรับตรวจคีย์", true end
    local HttpServiceKA = game:GetService("HttpService")

    local function kaPost(bodyStr)
        for attempt = 1, 3 do
            local okR, res = pcall(reqFnKA, {
                Url = "https://keyauth.win/api/1.3/",
                Method = "POST",
                Headers = {
                    ["Content-Type"] = "application/x-www-form-urlencoded",
                    ["User-Agent"] = "KeyAuth-RobloxClient/1.0",
                },
                Body = bodyStr,
            })
            if okR and type(res) == "table" then
                local status = tonumber(res.StatusCode or res.status_code) or 200
                if status ~= 429 and status < 500 then
                    local okJ, dec = pcall(HttpServiceKA.JSONDecode, HttpServiceKA, tostring(res.Body or res.body or ""))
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

    local function isTransientMsg(low)
        return string.find(low, "session", 1, true)
            or string.find(low, "rate", 1, true)
            or string.find(low, "limit", 1, true)
            or string.find(low, "too many", 1, true)
            or string.find(low, "try again", 1, true)
            or string.find(low, "timeout", 1, true)
            or string.find(low, "cloudflare", 1, true)
            or string.find(low, "maintenance", 1, true)
            or string.find(low, "busy", 1, true)
    end

    -- ลอง init + license สูงสุด 2 รอบกรณี KeyAuth คืน Invalid session ชั่วคราว
    local licData = nil
    local lastInitMsg = nil
    for round = 1, 2 do
        local initData = kaPost("type=init&name=SLEEPSHOP&ownerid=VQwjh30Q0R&ver=1.0&hash=")
        if not initData or not initData.success or not initData.sessionid then
            lastInitMsg = tostring((initData and initData.message) or "เชื่อมต่อ KeyAuth ไม่สำเร็จ")
            if round < 2 then task.wait(2 + math.random()) end
        else
            licData = kaPost(
                "type=license&key=" .. urlEnc(cleanKey)
                .. "&hwid=" .. urlEnc(cleanHwid)
                .. "&sessionid=" .. urlEnc(initData.sessionid)
                .. "&name=SLEEPSHOP&ownerid=VQwjh30Q0R"
            )
            if not licData then
                if round < 2 then task.wait(2 + math.random()) end
            elseif licData.success then
                break
            else
                local lowTmp = string.lower(tostring(licData.message or ""))
                if isTransientMsg(lowTmp) and round < 2 then
                    task.wait(2.5 + math.random())
                else
                    break
                end
            end
        end
    end

    if not licData then
        return false, nil, tostring(lastInitMsg or "เชื่อมต่อ KeyAuth ไม่สำเร็จ (ลองใหม่อีกครั้ง)"), true
    end
    if licData.success then
        local expText = "ตลอดชีพ (Lifetime)"
        local expTs = 0
        local subName = ""
        local info = type(licData.info) == "table" and licData.info or {}
        local subs = type(info.subscriptions) == "table" and info.subscriptions or nil
        if subs and type(subs[1]) == "table" then
            subName = tostring(subs[1].subscription or "")
            if subs[1].expiry then
                local ts = tonumber(subs[1].expiry)
                if ts and ts > 0 and ts < 2147483647 then
                    expTs = math.floor(ts)
                    pcall(function()
                        expText = os.date("%d/%m/%Y %H:%M", expTs)
                    end)
                end
            end
        end
        local lowSub = string.lower(subName)
        if lowSub == "weblog" or lowSub == "web_log" or lowSub == "logonly" or lowSub == "dashboard" then
            return false, nil, "คีย์นี้เป็นแพ็กเกจ Web Log Only (39฿) ใช้ได้เฉพาะสคริปต์ weblog.lua เท่านั้น!", false
        end
        return true, { expiryText = expText, expiryTs = expTs, subscription = subName, message = licData.message }, nil, false
    else
        local rawMsg = tostring(licData.message or "Invalid license key")
        local lowMsg = string.lower(rawMsg)
        -- ถ้าเป็น error ชั่วคราวจากเซิร์ฟเวอร์ KeyAuth (session/rate limit) ห้ามถือว่าคีย์ปลอมเด็ดขาด!
        if isTransientMsg(lowMsg) then
            return false, nil, "เซิร์ฟเวอร์ KeyAuth ตอบสนองชั่วคราว (" .. rawMsg .. ") กรุณาลองใหม่", true
        end
        local friendlyMsg = rawMsg
        if string.find(lowMsg, "hwid", 1, true) then
            friendlyMsg = "รหัสคีย์นี้ผูกอยู่กับเครื่องอื่นแล้ว (กรุณาแจ้งแอดมินเพื่อรีเซ็ต HWID)"
        elseif string.find(lowMsg, "already been used", 1, true) or string.find(lowMsg, "already used", 1, true) then
            friendlyMsg = "คีย์นี้ถูกใช้งานแล้ว/สถานะ User ไม่ตรงในระบบ (" .. cleanKey .. " — แจ้งแอดมินตรวจ KeyAuth)"
        elseif string.find(lowMsg, "expired", 1, true) then
            friendlyMsg = "License Key นี้หมดอายุการใช้งานแล้ว (ติดต่อร้านค้าเพื่อต่ออายุ)"
        elseif string.find(lowMsg, "banned", 1, true) or string.find(lowMsg, "suspended", 1, true) or string.find(lowMsg, "blacklisted", 1, true) then
            friendlyMsg = "License Key นี้ถูกระงับการใช้งาน"
        elseif string.find(lowMsg, "not found", 1, true) or string.find(lowMsg, "invalid license", 1, true) or string.find(lowMsg, "invalid key", 1, true) or string.find(lowMsg, "does not exist", 1, true) then
            friendlyMsg = "ไม่พบ License Key นี้ในระบบ (" .. cleanKey .. " | " .. rawMsg .. ")"
        end
        return false, nil, friendlyMsg, false
    end
end

local function verifyKeyAuth()
    if not AntiTamperCheck() then
        kaNotifyGlobal("SLEEP HUB - SECURITY", "ตรวจพบการดัดแปลงระบบ หยุดการทำงาน!")
        return false
    end

    local HttpServiceKA = game:GetService("HttpService")
    local KEY_FILENAME = "sleepshop_key.txt"
    local CACHE_FILENAME = "sleepshop_session.dat"
    local CACHE_DURATION_SECONDS = 21600 -- 6 ชั่วโมง (แต่ไม่เกินวันหมดอายุจริงของคีย์!)

    local reqFnKA = kaGetReqFn()
    local function readStoredKey()
        local candidates = {
            getgenv().key,
            getgenv().Key,
            type(getgenv().Config) == "table" and (getgenv().Config.LicenseKey or getgenv().Config.Key or getgenv().Config.key) or nil,
            cfg.WebDashboard and cfg.WebDashboard.LicenseKey or nil,
        }
        for _, v in ipairs(candidates) do
            if type(v) == "string" then
                -- ลบอักขระล่องหน/ช่องว่างที่ติดมาตอนก๊อปจาก Discord มือถือ
                local clean = v:gsub("[^%w%-_]", "")
                if clean ~= "" then return clean end
            end
        end
        local fileKey = nil
        pcall(function()
            if typeof(isfile) == "function" and typeof(readfile) == "function" and isfile(KEY_FILENAME) then
                local content = tostring(readfile(KEY_FILENAME) or ""):gsub("[^%w%-_]", "")
                if content ~= "" then fileKey = content end
            end
        end)
        return fileKey or ""
    end

    local userKey = readStoredKey()
    if userKey == "" then
        kaNotifyGlobal("SLEEP HUB - MISSING KEY", "กรุณาใส่คีย์ Sleep HUB ที่ getgenv().key = \"SLEEP-...\" ก่อนรัน!")
        return false
    end

    -- สูตร HWID เดียวกับไก่ตัน AA เป๊ะ 100% (ใช้คีย์เดียวกันข้ามเกมบนเครื่องเดิมไม่ติด HWID)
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
                if cid and cid ~= "" then
                    hwid = "PC_" .. tostring(cid):gsub("%s+", "")
                end
            end
        end)
    end
    if (not hwid or hwid == "") and reqFnKA then
        pcall(function()
            local res = reqFnKA({ Url = "https://api.ipify.org", Method = "GET" })
            if type(res) == "table" and res.Body then
                local ip = tostring(res.Body):gsub("%s+", "")
                if #ip >= 7 and #ip <= 45 then hwid = "IP_" .. ip end
            end
        end)
    end
    if not hwid or hwid == "" then
        pcall(function()
            hwid = "DEV_" .. tostring(game:GetService("RbxAnalyticsService"):GetClientId())
        end)
    end
    local cleanHwid = tostring(hwid or "SLEEP_DEFAULT_DEVICE"):gsub("%s+", "")
    if #cleanHwid < 20 then
        cleanHwid = "SLEEP_" .. cleanHwid .. "_DEVICE_HWID_TOKEN"
    end

    local function saveCache(k, fp, expText, expTs)
        if typeof(writefile) ~= "function" then return end
        local nowTs = os.time()
        local cacheExp = nowTs + CACHE_DURATION_SECONDS
        if expTs and expTs > 0 and expTs < cacheExp then
            cacheExp = expTs
        end
        pcall(function()
            writefile(CACHE_FILENAME, HttpServiceKA:JSONEncode({
                key = k,
                fingerprint = fp,
                created_at = nowTs,
                expires_at = cacheExp,
                key_expiry_ts = expTs or 0,
                expiry_text = expText or "ตลอดชีพ (Lifetime)",
            }))
        end)
    end

    local function readCache(k, fp)
        if typeof(isfile) ~= "function" or typeof(readfile) ~= "function" or not isfile(CACHE_FILENAME) then return nil end
        local raw = nil
        pcall(function() raw = readfile(CACHE_FILENAME) end)
        if not raw or raw == "" then return nil end
        local okD, obj = pcall(HttpServiceKA.JSONDecode, HttpServiceKA, raw)
        if not okD or type(obj) ~= "table" then return nil end
        local nowTs = os.time()
        if obj.key == k and obj.fingerprint == fp and obj.expires_at and nowTs < obj.expires_at then
            local kExp = tonumber(obj.key_expiry_ts) or 0
            if kExp > 0 and nowTs >= kExp then
                pcall(function() if typeof(delfile) == "function" then delfile(CACHE_FILENAME) end end)
                return nil
            end
            return obj
        end
        return nil
    end

    -- 1) Local Session Cache (ไม่เกินวันหมดอายุจริงของคีย์)
    local cached = readCache(userKey, cleanHwid)
    if cached then
        licenseState.valid = true
        licenseState.key = userKey
        licenseState.hwid = cleanHwid
        licenseState.expiryText = tostring(cached.expiry_text or "Active")
        licenseState.expiryTs = tonumber(cached.key_expiry_ts) or 0
        licenseState.lastOnlineCheck = os.time()
        cfg.WebDashboard.LicenseKey = userKey
        kaNotifyGlobal("SLEEP HUB - VERIFIED", "คีย์ผ่านแล้ว (Cache) • หมดอายุ: " .. licenseState.expiryText)
        return true
    end

    -- 3) Online KeyAuth Verification
    local okKA, infoKA, errKA, isNetErr = kaOnlineValidate(userKey, cleanHwid)
    if okKA and type(infoKA) == "table" then
        if infoKA.expiryTs > 0 and os.time() >= infoKA.expiryTs then
            kaNotifyGlobal("SLEEP HUB - KEY EXPIRED", "License Key นี้หมดอายุการใช้งานแล้ว (ติดต่อร้านค้าเพื่อต่ออายุ)")
            return false
        end
        licenseState.valid = true
        licenseState.key = userKey
        licenseState.hwid = cleanHwid
        licenseState.expiryText = infoKA.expiryText or "ตลอดชีพ (Lifetime)"
        licenseState.expiryTs = tonumber(infoKA.expiryTs) or 0
        licenseState.lastOnlineCheck = os.time()
        cfg.WebDashboard.LicenseKey = userKey
        pcall(function() if typeof(writefile) == "function" then writefile(KEY_FILENAME, userKey) end end)
        saveCache(userKey, cleanHwid, licenseState.expiryText, licenseState.expiryTs)
        kaNotifyGlobal("SLEEP HUB - VERIFIED", "ยืนยันคีย์สำเร็จ! • หมดอายุ: " .. licenseState.expiryText)
        return true
    end

    kaNotifyGlobal("SLEEP HUB - KEY REJECTED", tostring(errKA or "คีย์ไม่ถูกต้อง หมดอายุ หรือติดล็อกเครื่อง"))
    return false
end
if not verifyKeyAuth() then return end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local VirtualUser = game:GetService("VirtualUser")
local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local LocalPlayer = Players.LocalPlayer

-- ล้าง UI เก่าค้างใน CoreGui / gethui ก่อน require โมดูลเกม
pcall(function()
    local oldParent = (typeof(gethui) == "function" and gethui()) or CoreGui
    for _, n in ipairs({ "KaiTanDashboard", "KaiTanOverlay", "XSHubDashboard", "SleepHubDashboard" }) do
        if oldParent:FindFirstChild(n) then oldParent[n]:Destroy() end
    end
end)

-- โหลด Custom Logo (xs_logo.png) ก่อน require โมดูลเกม
local LOGO_ASSET = ""
pcall(function()
    if typeof(isfile) == "function" and isfile("xs_logo.png") and typeof(getcustomasset) == "function" then
        LOGO_ASSET = getcustomasset("xs_logo.png")
    end
end)

local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local Shared = ReplicatedStorage:WaitForChild("Shared")
local Defs = require(Shared:WaitForChild("Defs"))
local Assets = require(ReplicatedStorage:WaitForChild("Client"):WaitForChild("Assets"))

local _setId = setthreadidentity or setidentity or set_thread_identity or (type(syn) == "table" and syn.set_thread_identity)
local _getId = getthreadidentity or getidentity or get_thread_identity or (type(syn) == "table" and syn.get_thread_identity)

local function gameCall(fn, ...)
    if type(fn) ~= "function" then return false, nil end
    local oldId = _getId and _getId() or nil
    if _setId and oldId and oldId ~= 2 then pcall(_setId, 2) end
    local ok, a, b, c = pcall(fn, ...)
    if _setId and oldId and oldId ~= 2 then pcall(_setId, oldId) end
    return ok, a, b, c
end

local function optRequire(mod)
    if not mod then return nil end
    local ok, res = gameCall(require, mod)
    return ok and res or nil
end

local Meta      = optRequire(Shared:FindFirstChild("Meta"))
local StoryMod  = optRequire(Shared:FindFirstChild("Story"))
local BossRush  = optRequire(Shared:FindFirstChild("BossRush"))
local RaidMod   = optRequire(Shared:FindFirstChild("Raid"))
local WorldBoss = optRequire(Shared:FindFirstChild("WorldBoss"))
local Tavern    = optRequire(Shared:FindFirstChild("Tavern"))
local PetsMod   = optRequire(Shared:FindFirstChild("Pets"))
local EquipMod  = optRequire(Shared:FindFirstChild("Equip"))
local GuildMod  = optRequire(Shared:FindFirstChild("Guild"))
local BondMod   = optRequire(Shared:FindFirstChild("Bond"))
local RamenMod  = optRequire(Shared:FindFirstChild("Ramen"))
local CrestsMod = optRequire(Shared:FindFirstChild("Crests"))
local TokenShop = optRequire(Shared:FindFirstChild("TokenShop"))
local ElemRush  = optRequire(Shared:FindFirstChild("ElemRush"))
    or optRequire(Shared:FindFirstChild("ElementalRush"))
    or optRequire(Shared:FindFirstChild("Elemental"))

local ClientFolder = ReplicatedStorage:FindFirstChild("Client")
local ClientUI     = {
    get = function(name)
        if not ClientFolder then return nil end
        local sc = ClientFolder:FindFirstChild("Screens")
        return optRequire((sc and sc:FindFirstChild(name)) or ClientFolder:FindFirstChild(name) or ClientFolder:FindFirstChild(name, true))
    end,
}
ClientUI.Windows   = ClientUI.get("Windows")
ClientUI.ReviveUI  = ClientUI.get("ReviveUI")
ClientUI.State     = ClientUI.get("State")
local StoryUI      = ClientUI.get("StoryUI")
local BossRushUI   = ClientUI.get("BossRushUI")
local RaidUI       = ClientUI.get("RaidUI")
local SecretUI     = ClientUI.get("SecretUI")
local ElemRushUI   = ClientUI.get("ElemRushUI")
local DungeonUI    = ClientUI.get("DungeonUI")
local GuildUI      = ClientUI.get("GuildUI")
local TutorialUI   = ClientUI.get("TutorialUI")

local function isInSpecialMode()
    local function chk(mod, fn)
        if type(mod) == "table" and type(mod[fn]) == "function" then
            local ok, res = pcall(mod[fn])
            if ok and res == true then return true end
        end
        return false
    end
    return chk(StoryUI, "InStory")
        or chk(BossRushUI, "InRush")
        or chk(RaidUI, "InRaid")
        or chk(SecretUI, "InFight")
        or chk(ElemRushUI, "InFight")
        or chk(DungeonUI, "InFight")
        or chk(GuildUI, "InFight")
end

--// ====================================================================
--// 1. POTATO MODE & ANTI-AFK
--// ====================================================================
if cfg.PotatoMode then
    pcall(function()
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
        for _, v in ipairs(workspace:GetDescendants()) do
            if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") then
                v.Enabled = false
            end
        end
    end)
end

--// ====================================================================
--// 1.5 ANTI-AFK (3-LAYER) + AUTO RECONNECT (4-LAYER) + KEY EXPIRY WATCHDOG
--// ====================================================================
local GuiService = game:GetService("GuiService")
local TeleportServiceGuard = game:GetService("TeleportService")

if cfg.AntiAFK then
    -- ชั้นที่ 1: ปิด Idled connections เดิมของเกม
    if typeof(getconnections) == "function" then
        pcall(function()
            for _, conn in ipairs(getconnections(LocalPlayer.Idled)) do
                pcall(function()
                    if conn.Disable then conn:Disable()
                    elseif conn.Disconnect then conn:Disconnect() end
                end)
            end
        end)
    end
    local function sendAntiAfkPulse()
        pcall(function()
            local vim = game:GetService("VirtualInputManager")
            if vim and vim.SendKeyEvent then
                vim:SendKeyEvent(true, Enum.KeyCode.RightControl, false, game)
                task.wait(0.02)
                vim:SendKeyEvent(false, Enum.KeyCode.RightControl, false, game)
            end
        end)
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end
    -- ชั้นที่ 2: จับ Idled Event + ยิงทุก 60 วิ
    if _G.SleepAPL_AntiAfkConn then
        pcall(function() _G.SleepAPL_AntiAfkConn:Disconnect() end)
    end
    _G.SleepAPL_AntiAfkConn = LocalPlayer.Idled:Connect(sendAntiAfkPulse)
    _G.SleepAPL_AntiAfkActive = true
    -- ชั้นที่ 3: Heartbeat 60 วิ + เคลียร์ RAM (GC) ทุก 3 นาที (เปิด 30+ จอไม่กินแรมพุ่ง)
    task.spawn(function()
        local gcTimer = tick()
        while _G.SleepAPL_AntiAfkActive and licenseState.valid do
            task.wait(60)
            if _G.SleepAPL_AntiAfkActive and licenseState.valid then
                sendAntiAfkPulse()
            end
            if tick() - gcTimer > 180 then
                gcTimer = tick()
                pcall(function() collectgarbage("collect") end)
            end
        end
    end)
end

-- ระบบกันหลุด 4 ชั้น (Auto Reconnect เหมือน AA เป๊ะ + Retry + TeleportInitFailed)
if cfg.AutoReconnect ~= false then
    task.spawn(function()
        local lastReconAt = 0
        local function queueReloadForReconnect()
            pcall(function()
                local qot = queue_on_teleport or (type(syn) == "table" and syn.queue_on_teleport) or (type(fluxus) == "table" and fluxus.queue_on_teleport)
                if typeof(qot) ~= "function" then return end
                local loaderUrl = tostring(getgenv().LoaderUrl or (cfg.AutoTrade and cfg.AutoTrade.LoaderUrl) or "https://raw.githubusercontent.com/sleephub-dev/sleephub/main/apl.lua")
                local modeVal = tostring((type(getgenv().Config) == "table" and getgenv().Config.Mode) or "All")
                local k = tostring(licenseState.key or (cfg.WebDashboard and cfg.WebDashboard.LicenseKey) or getgenv().key or "")
                qot(string.format('getgenv().key=%q;getgenv().Config=getgenv().Config or {};getgenv().Config.Mode=%q;loadstring(game:HttpGet(%q))()', k, modeVal, loaderUrl))
            end)
        end

        local function triggerReconnect(reason)
            if not licenseState.valid then return end
            if os.clock() - lastReconAt < 12 then return end
            lastReconAt = os.clock()
            warn("[SLEEP HUB RECONNECT] ตรวจพบหลุดจากเซิร์ฟเวอร์ (" .. tostring(reason) .. ") กำลังรีเชื่อมต่ออัตโนมัติ...")
            queueReloadForReconnect()
            task.wait(1.5)
            pcall(function()
                local promptGui = CoreGui:FindFirstChild("RobloxPromptGui")
                local reconBtn = promptGui and promptGui:FindFirstChild("ReconnectButton", true)
                if reconBtn and reconBtn.Visible then
                    for _, sig in ipairs({ "Activated", "MouseButton1Click", "MouseButton1Down" }) do
                        local cons = typeof(getconnections) == "function" and getconnections(reconBtn[sig])
                        for _, c in ipairs(cons or {}) do pcall(function() c:Fire() end) end
                    end
                    if typeof(firesignal) == "function" then pcall(firesignal, reconBtn.Activated) end
                end
            end)
            task.wait(2.5)
            pcall(function()
                TeleportServiceGuard:Teleport(game.PlaceId, LocalPlayer)
            end)
        end

        -- ชั้นที่ 1: GuiService.ErrorMessageChanged (Error 277 / 267 / 279 / 260)
        pcall(function()
            GuiService.ErrorMessageChanged:Connect(function()
                local errCode = 0
                pcall(function() errCode = GuiService:GetErrorCode().Value end)
                if errCode and errCode > 0 then
                    triggerReconnect("ErrorCode " .. tostring(errCode))
                end
            end)
        end)

        -- ชั้นที่ 2: CoreGui RobloxPromptGui ErrorPrompt
        pcall(function()
            local promptGui = CoreGui:WaitForChild("RobloxPromptGui", 5)
            local overlay = promptGui and promptGui:WaitForChild("promptOverlay", 5)
            if overlay then
                overlay.ChildAdded:Connect(function(child)
                    if child.Name == "ErrorPrompt" then
                        triggerReconnect("ErrorPrompt")
                    end
                end)
                for _, ch in ipairs(overlay:GetChildren()) do
                    if ch.Name == "ErrorPrompt" then
                        triggerReconnect("ErrorPromptExisting")
                    end
                end
            end
        end)

        -- ชั้นที่ 3: TeleportService.TeleportInitFailed (เช่น วาร์ปเข้าห้องเต็ม)
        pcall(function()
            TeleportServiceGuard.TeleportInitFailed:Connect(function(plr, res, msg)
                if plr == LocalPlayer then
                    if getgenv().__SLEEP_HOPPING then return end
                    warn("[SLEEP HUB RECONNECT] TeleportInitFailed: " .. tostring(res) .. " " .. tostring(msg))
                    task.wait(4)
                    if licenseState.valid and not getgenv().__SLEEP_HOPPING then
                        pcall(function() TeleportServiceGuard:Teleport(game.PlaceId, LocalPlayer) end)
                    end
                end
            end)
        end)

        -- ชั้นที่ 4: Polling ตรวจปุ่ม ReconnectButton ทุก 1 วินาที
        while licenseState.valid do
            task.wait(1)
            pcall(function()
                local promptGui = CoreGui:FindFirstChild("RobloxPromptGui")
                local reconBtn = promptGui and promptGui:FindFirstChild("ReconnectButton", true)
                if reconBtn and reconBtn.Visible then
                    triggerReconnect("ReconnectButtonVisible")
                end
            end)
        end
    end)
end

-- ระบบเฝ้าตรวจวันหมดอายุคีย์ระหว่างรันบอท (Expiry Watchdog — หยุดบอททันทีเมื่อคีย์หมดอายุ!)
task.spawn(function()
    local function haltOnExpired(reasonMsg)
        licenseState.valid = false
        _G.SleepAPL_AntiAfkActive = false
        pcall(function()
            if typeof(delfile) == "function" and typeof(isfile) == "function" and isfile("sleepshop_session.dat") then
                delfile("sleepshop_session.dat")
            end
        end)
        pcall(function()
            local pg = LocalPlayer:FindFirstChild("PlayerGui")
            for _, n in ipairs({ "SleepHubDashboard", "XSHubDashboard", "KaiTanDashboard" }) do
                if pg and pg:FindFirstChild(n) then pg[n]:Destroy() end
                if CoreGui and CoreGui:FindFirstChild(n) then CoreGui[n]:Destroy() end
            end
        end)
        kaNotifyGlobal("SLEEP HUB - KEY EXPIRED", reasonMsg or "License Key หมดอายุแล้ว กรุณาต่ออายุที่ร้าน Sleep HUB")
    end

    local nextRecheckGap = 1800 + math.random(60, 600)
    local consecutiveRejects = 0
    while licenseState.valid do
        task.wait(30)
        if not licenseState.isMaster then
            local nowTs = os.time()
            -- เช็ค Local Timestamp ทันที (ไม่ต้องเปลือง Request)
            if licenseState.expiryTs > 0 and nowTs >= licenseState.expiryTs then
                haltOnExpired("License Key หมดอายุแล้ว (" .. tostring(licenseState.expiryText) .. ") กรุณาต่ออายุ!")
                break
            end
            -- เช็คออนไลน์กับ KeyAuth ซ้ำแบบสุ่มทุก 31–40 นาที (กัน 50 จอยิงพร้อมกันจนติด Rate Limit!)
            if (nowTs - (licenseState.lastOnlineCheck or 0)) >= nextRecheckGap then
                licenseState.lastOnlineCheck = nowTs
                nextRecheckGap = 1800 + math.random(60, 600)
                local okRecheck, infoRecheck, errRecheck, isNetErr = kaOnlineValidate(licenseState.key, licenseState.hwid)
                if okRecheck and type(infoRecheck) == "table" then
                    consecutiveRejects = 0
                    licenseState.expiryText = infoRecheck.expiryText or licenseState.expiryText
                    licenseState.expiryTs = tonumber(infoRecheck.expiryTs) or licenseState.expiryTs
                elseif not isNetErr then
                    consecutiveRejects = consecutiveRejects + 1
                    -- ต้องโดนปฏิเสธชัดเจน 2 รอบติดกันเท่านั้นถึงจะปิดบอท (กัน KeyAuth สะดุดแล้วเตะลูกค้าออก!)
                    if consecutiveRejects >= 2 then
                        haltOnExpired(errRecheck or "License Key หมดอายุหรือถูกระงับการใช้งาน!")
                        break
                    else
                        nextRecheckGap = 120 -- รอ 2 นาทีแล้วเช็คยืนยันซ้ำอีกครั้ง
                    end
                end
            end
        end
    end
end)

--// ====================================================================
--// 2. HELPERS, DATA ACCESS & LOGGING
--// ====================================================================
local cachedData = nil

-- รับข้อมูลล่าสุดจากเซิร์ฟเวอร์แบบ Real-Time 0ms ทุกครั้งที่เพชร/เลเวล/กระเป๋าเปลี่ยน!
local dataEv = Remotes:FindFirstChild("Data")
if dataEv and dataEv:IsA("RemoteEvent") then
    dataEv.OnClientEvent:Connect(function(payload)
        if type(payload) == "table" and type(rawget(payload, "owned")) == "table" then
            cachedData = payload
        end
    end)
end

local function getPlayerData()
    -- 1. วิธีหลัก (ใช้ได้กับทุกตัวรัน ไม่ต้องพึ่ง getgc และอัปเดตสดตลอดเวลา!)
    if ClientUI and ClientUI.State and type(ClientUI.State.Data) == "function" then
        local okS, sd = pcall(ClientUI.State.Data)
        if okS and type(sd) == "table" and type(rawget(sd, "owned")) == "table" then
            cachedData = sd
            return sd
        end
    end
    -- 2. สำรองจาก OnClientEvent
    if cachedData and type(rawget(cachedData, "owned")) == "table" then
        return cachedData
    end
    -- 3. สำรองจาก getgc(true)
    if typeof(getgc) ~= "function" then return nil end
    -- เลือกตารางที่ใหม่ที่สุด (ค่า now สูงสุด) จะได้ไม่ไปหยิบข้อมูลเก่าค้างในหน่วยความจำ
    local bestTbl, bestNow = nil, -1
    for _, v in ipairs(getgc(true)) do
        if type(v) == "table" and type(rawget(v, "team")) == "table" and type(rawget(v, "owned")) == "table" then
            local n = tonumber(rawget(v, "now")) or 0
            if n > bestNow then
                bestNow = n
                bestTbl = v
            end
        end
    end
    if bestTbl then cachedData = bestTbl end
    return cachedData
end

local function fmtNum(n)
    local s = tostring(math.floor(tonumber(n) or 0))
    return s:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
end

local function sumTbl(t)
    if type(t) == "number" then return t end
    if type(t) ~= "table" then return 0 end
    local s = 0
    for _, v in pairs(t) do
        if type(v) == "number" then s = s + v end
    end
    return s
end

local function safeInvoke(remoteName, ...)
    local remote = Remotes:FindFirstChild(remoteName)
    if remote and remote:IsA("RemoteFunction") then
        local ok, res = pcall(remote.InvokeServer, remote, ...)
        if ok then return res end
    end
    return nil
end

local function safeFire(remoteName, ...)
    local remote = Remotes:FindFirstChild(remoteName)
    if remote and remote:IsA("RemoteEvent") then
        pcall(remote.FireServer, remote, ...)
    end
end

local function clickButton(btn)
    if not (btn and btn.Visible) then return end
    if typeof(firesignal) == "function" then
        pcall(firesignal, btn.Activated)
        pcall(firesignal, btn.MouseButton1Click)
    elseif typeof(getconnections) == "function" then
        for _, sig in ipairs({ btn.Activated, btn.MouseButton1Click }) do
            pcall(function()
                for _, c in ipairs(getconnections(sig)) do pcall(function() c:Fire() end) end
            end)
        end
    end
end

local logLines = {}
local currentActivity = "IDLE / INFINITE"
local function addLog(msg)
    local t = os.date("%H:%M:%S")
    table.insert(logLines, 1, string.format("%s  %s", t, msg))
    if #logLines > 13 then table.remove(logLines) end
end

local function serverNow()
    if ClientUI and ClientUI.State and type(ClientUI.State.Now) == "function" then
        local okS, nS = pcall(ClientUI.State.Now)
        if okS and type(nS) == "number" and nS > 0 then return nS end
    end
    if Defs and Defs.ServerNow then
        local ok, n = pcall(Defs.ServerNow)
        if ok and type(n) == "number" and n > 0 then return n end
    end
    return os.time()
end

local function getTeamPower(data)
    if Meta and Meta.TeamPower then
        local ok, p = gameCall(Meta.TeamPower, data)
        if ok and type(p) == "number" and p > 0 then return p end
    end
    local attrPwr = LocalPlayer and tonumber(LocalPlayer:GetAttribute("Power"))
    if attrPwr and attrPwr > 0 then return attrPwr end
    return 0
end

--// ====================================================================
--// 3. ALL AUTOMATION MODULES (APL_Config)
--// ====================================================================
local modeFailCooldown = {}
local activeModeAttempt = nil

local function isModeCoolingDown(modeKey, curPower)
    local cd = modeFailCooldown[modeKey]
    if not cd then return false end
    if curPower >= (cd.powerAtFail or 0) * 1.08 or os.clock() >= (cd.untilAt or 0) then
        modeFailCooldown[modeKey] = nil
        return false
    end
    return true
end

local function markCurrentModeFailed(curPower)
    if not activeModeAttempt then return end
    local mk = tostring(activeModeAttempt.key or "")
    if mk ~= "" then
        local failCd = tonumber(cfg.StoryFailCooldown) or 600
        modeFailCooldown[mk] = {
            untilAt = os.clock() + failCd,
            powerAtFail = activeModeAttempt.powerAtTry or curPower or 0,
        }
        addLog("Mode failed (" .. mk .. ") -> Back to farm!")
    end
    activeModeAttempt = nil
end

local lastTutTry = 0
local function skipTutorialAndUI()
    local d = getPlayerData()

    -- 1. จบ Tutorial ฝั่งเซิร์ฟเวอร์อัตโนมัติ (สุ่มฟรี x10 รอบแรก + กดรับโบนัสเพชร Tutorial("done") + ปิดหน้าต่างทั้งหมด!)
    local tutState = type(d) == "table" and tonumber(d.tut) or nil
    if tutState ~= nil and tutState < 2 and (os.clock() - lastTutTry >= 3) then
        lastTutTry = os.clock()
        if tutState == 0 then
            local rPull = safeInvoke("Tutorial", "pull")
            if type(rPull) == "table" and (rPull.ok or rPull.used or rPull.results) then
                d.tut = 1
                addLog("Tutorial Free x10 Summon!")
                task.wait(0.3)
            end
        end
        local rDone = safeInvoke("Tutorial", "done")
        if type(rDone) == "table" and rDone.ok then
            d.tut = 2
            addLog("Tutorial Done (+" .. fmtNum(rDone.gems or 0) .. "g)!")
            if TutorialUI and type(TutorialUI.OnData) == "function" then
                gameCall(TutorialUI.OnData, { tut = 2 })
            end
        end
    end

    -- 2. ปิดหน้าต่าง TutorialUI ฝั่งหน้าจอทันที (WELCOME / LET'S GO! / NEXT / SKIP TIPS / START PLAYING)
    if TutorialUI and type(TutorialUI.Active) == "function" then
        local okA, active = gameCall(TutorialUI.Active)
        if okA and active then
            local _, step = gameCall(TutorialUI.Step)
            if step == "welcome" or step == "done" then
                gameCall(TutorialUI.Go)
            elseif step == "team" or step == "special" or step == "heroes" or step == "play" or step == "rewards" then
                gameCall(TutorialUI.Skip)
            elseif tutState == 2 and type(TutorialUI.OnData) == "function" then
                gameCall(TutorialUI.OnData, { tut = 2 })
            end
        end
    end

    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    local hud = pg and pg:FindFirstChild("RollBrawl") and pg.RollBrawl:FindFirstChild("HUD")
    if not hud then return end

    -- Fallback กดปุ่มในหน้าต่าง Tutorial ถ้ายังเปิดค้างอยู่
    local tut = hud:FindFirstChild("Tutorial")
    if tut and tut.Visible then
        local center = tut:FindFirstChild("TutorialCenter")
        if center and center.Visible then
            clickButton(center:FindFirstChild("TutorialGo"))
        end
        local bubble = tut:FindFirstChild("TutorialBubble")
        if bubble and bubble.Visible then
            clickButton(bubble:FindFirstChild("TutorialSkip") or bubble:FindFirstChild("TutorialNext"))
        end
        if tutState == 2 then
            pcall(function() tut.Visible = false end)
        end
    end

    -- Auto-dismiss YOUR TEAM FELL! (กด GIVE UP อัตโนมัติ ไม่เสีย Robux และติดคูลดาวน์โหมดที่แพ้ทันที กันลูปตายซ้ำ!)
    local revWin = hud:FindFirstChild("Revive")
    local revOpen = (revWin and revWin.Visible)
        or (ClientUI.ReviveUI and type(ClientUI.ReviveUI.IsOpen) == "function" and select(2, pcall(ClientUI.ReviveUI.IsOpen)) == true)
        or (ClientUI.Windows and type(ClientUI.Windows.IsOpen) == "function" and select(2, pcall(ClientUI.Windows.IsOpen, "Revive")) == true)
    if revOpen then
        safeInvoke("Revive", "giveup")
        if revWin then pcall(function() revWin.Visible = false end) end
        markCurrentModeFailed(d and getTeamPower(d) or 0)
        addLog("Team fell -> Give up & Farm!")
    end

    -- Auto-dismiss post-fight Result / Victory / Back / Leave / Continue popups so Raid/Story/BossRush never stalls
    -- รองรับทั้ง PlaceVersion 917 (Windows.IsOpen + Remote leave) และแบบ HUD เดิม!
    local resultWinNames = { "RaidResult", "RushResult", "GuildBossResult", "StageResult", "StoryResult", "ElemResult", "DungeonResult", "DuelResult", "Result", "Results", "Victory", "Reward", "Rewards" }
    local winMod = ClientUI and ClientUI.Windows
    local raidAutoOn = (d and d.raidAuto == true)
    if winMod and type(winMod.IsOpen) == "function" then
        if (not raidAutoOn) and select(2, pcall(winMod.IsOpen, "RaidResult")) == true then
            safeInvoke("Raid", "leave")
            if type(winMod.Close) == "function" then pcall(winMod.Close, "RaidResult") end
        end
        for _, wName in ipairs({ "GuildBossResult", "StageResult", "StoryResult", "ElemResult", "DungeonResult", "DuelResult" }) do
            if select(2, pcall(winMod.IsOpen, wName)) == true then
                if type(winMod.Close) == "function" then pcall(winMod.Close, wName) end
            end
        end
    end
    local function clickResultBackBtn(win)
        if not win or not win.Visible then return end
        for _, v in ipairs(win:GetDescendants()) do
            if v:IsA("GuiButton") and v.Visible then
                local t = string.lower(tostring(v.Name) .. " " .. tostring((v:IsA("TextButton") and v.Text) or ""))
                if t:find("back") or t:find("leave") or t:find("exit") or t:find("continue") or t:find("close") or t:find("ok") or t:find("claim") or t:find("confirm") then
                    clickButton(v)
                end
            end
        end
    end
    for _, winName in ipairs(resultWinNames) do
        if not (raidAutoOn and winName == "RaidResult") then
            local win = hud:FindFirstChild(winName) or hud:FindFirstChild(winName, true)
            if win then
                if not win:GetAttribute("__SleepWatched") then
                    pcall(function()
                        win:SetAttribute("__SleepWatched", true)
                        win:GetPropertyChangedSignal("Visible"):Connect(function()
                            if win.Visible and not (winName == "RaidResult" and d and d.raidAuto == true) then
                                task.delay(0.15, function() clickResultBackBtn(win) end)
                            end
                        end)
                    end)
                end
                if win.Visible then clickResultBackBtn(win) end
            end
        end
    end

    -- Auto-toggle in-game AUTO RAID ผ่าน Remote จริง (Setting:FireServer("raidAuto", bool)) ใช้ได้ 100% ทั้ง PC, Delta มือถือ และ Spellex!
    -- ถ้าเปิด Boss Rush ไว้และคูลดาวน์ Boss Rush รีเสร็จแล้ว (RestLeft <= 0) ให้ปิด AUTO RAID ทันทีเพื่อออกล็อบบี้ไปลง Boss Rush!
    pcall(function()
        if not d then return end
        local bossRushReady = false
        if todo["Boss Rush"] and BossRush and type(BossRush.Rushes) == "table" then
            local rl = (BossRush.RestLeft and select(2, gameCall(BossRush.RestLeft, d.rushClearAt, serverNow()))) or 0
            if (tonumber(rl) or 0) <= 0 then bossRushReady = true end
        end
        local wantAutoRaid = (cfg.ModeName == "RAID HUNTER" and type(cfg.RaidBosses) == "table" and #cfg.RaidBosses == 1 and not bossRushReady)
        local curAutoRaid = (d.raidAuto == true)
        if curAutoRaid ~= wantAutoRaid then
            safeFire("Setting", "raidAuto", wantAutoRaid)
            d.raidAuto = wantAutoRaid
        end
        -- Auto-enable in-game AUTO FIGHT SECRET BOSS (sbAuto = true, sbIgnore = false) เพื่อตีบอสลับหาเพชร + อาวุธ Secret ฟรีทันทีที่โผล่!
        if cfg.AutoSecretBoss ~= false then
            local opts = type(d.opts) == "table" and d.opts or nil
            if (not opts) or opts.sbIgnore == true then
                safeFire("Setting", "opt", { "sbIgnore", false })
                if opts then opts.sbIgnore = false end
            end
            if (not opts) or opts.sbAuto ~= true then
                safeFire("Setting", "opt", { "sbAuto", true })
                if opts then opts.sbAuto = true end
            end
        end
    end)

    -- Collect Offline UI fallback
    if todo["Claim Rewards"] then
        local offline = hud:FindFirstChild("Offline")
        if offline and offline.Visible then
            for _, v in ipairs(offline:GetDescendants()) do
                if v:IsA("GuiButton") and v.Visible then clickButton(v) end
            end
        end
    end

    -- Auto-close CrestRoll popup (KeepOld / EquipNew) so it never blocks screen
    local crestRoll = hud:FindFirstChild("CrestRoll")
    if crestRoll and crestRoll.Visible then
        local d = getPlayerData()
        local pend = d and d.crestPending
        local chooseNew = false
        if type(pend) == "table" and pend.c and CrestsMod then
            local cDef = (CrestsMod.Def and CrestsMod.Def(pend.c)) or (CrestsMod.Defs and CrestsMod.Defs[pend.c])
            local newR = (type(cDef) == "table" and tonumber(cDef.r)) or 0
            local hid = pend.f or pend.id
            local curC = hid and type(d.crests) == "table" and d.crests[hid]
            local curKey = type(curC) == "table" and (curC.k or curC.id or curC.c) or curC
            local curDef = curKey and ((CrestsMod.Def and CrestsMod.Def(curKey)) or (CrestsMod.Defs and CrestsMod.Defs[curKey]))
            local oldR = (type(curDef) == "table" and tonumber(curDef.r)) or 0
            chooseNew = (newR > oldR)
        end
        local targetBtn = crestRoll:FindFirstChild(chooseNew and "EquipNew" or "KeepOld")
        clickButton(targetBtn)
        if not pend then
            pcall(function() crestRoll:Destroy() end)
        end
    end

    -- Speed 2x
    if cfg.AutoSpeed2x then
        local speedBtn = hud:FindFirstChild("Speed")
        if speedBtn and speedBtn.Visible then
            for _, v in ipairs(speedBtn:GetDescendants()) do
                if v:IsA("TextLabel") and string.find(v.Text, "1x") then
                    clickButton(speedBtn)
                    break
                end
            end
        end
    end
end

-- [1] Codes (Auto-Redeem โค้ดฟรี Lv.1-55 + โค้ดที่ผู้ใช้ใส่เพิ่ม ตรวจเลเวลอัตโนมัติ)
local Farm = (function()
local BUILTIN_CODES = {
    { code = "40KCCU",  minLv = 1 },
    { code = "50KCCU",  minLv = 30 },
    { code = "100KCCU", minLv = 40 },
    { code = "150KCCU", minLv = 50 },
    { code = "200KCCU", minLv = 50 },
    { code = "310KCCU", minLv = 55 },
}
local redeemedCodeCache = {}
local function doRedeemCodes(data)
    local curLv = (type(data) == "table" and tonumber(data.level)) or 1
    local usedTbl = (type(data) == "table" and type(data.codes) == "table") and data.codes or {}

    local function tryCode(codeStr)
        if type(codeStr) ~= "string" or codeStr == "" then return end
        local up = string.upper(codeStr)
        if redeemedCodeCache[up] or usedTbl[codeStr] or usedTbl[up] then return end
        local res = safeInvoke("Code", codeStr)
        if type(res) == "table" and res.ok then
            redeemedCodeCache[up] = true
            addLog("Code OK: " .. codeStr)
        elseif type(res) == "table" and type(res.msg) == "string" then
            local ml = string.lower(res.msg)
            if string.find(ml, "already") or string.find(ml, "used") or string.find(ml, "expired") or string.find(ml, "invalid") then
                redeemedCodeCache[up] = true
            end
        end
        task.wait(0.25)
    end

    if cfg.AutoRedeemBuiltinCodes then
        for _, entry in ipairs(BUILTIN_CODES) do
            if curLv >= entry.minLv then
                tryCode(entry.code)
            end
        end
    end
    if type(cfg.Codes) == "table" then
        for _, code in ipairs(cfg.Codes) do
            tryCode(code)
        end
    end
end

-- [2] Claim Rewards (Daily, Offline, Group, All Quests/Achievements, Bonus, Index Milestones)
local lastClaimAt = 0
local function doClaimRewards(data)
    if not todo["Claim Rewards"] then return end
    if os.clock() - lastClaimAt < 15 then return end
    lastClaimAt = os.clock()

    local rOff = safeInvoke("Claim", "offline")
    if type(rOff) == "table" and rOff.ok then addLog("Claimed Offline!") end

    local rDay = safeInvoke("Claim", "daily")
    if type(rDay) == "table" and rDay.ok then addLog("Claimed Daily Gift!") end

    if not data.groupGift then
        local rGrp = safeInvoke("Claim", "group")
        if type(rGrp) == "table" and rGrp.ok then addLog("Claimed Group Gift!") end
    end

    local rAll = safeInvoke("Claim", "all")
    if type(rAll) == "table" and rAll.ok and rAll.reward and (rAll.reward.count or 0) > 0 then
        addLog("Claimed " .. tostring(rAll.reward.count) .. " Quests/Achs")
    end

    local rBonus = safeInvoke("Claim", "bonus")
    if type(rBonus) == "table" and rBonus.ok then addLog("Claimed Mission Bonus!") end

    -- Collection Index Milestones
    if Meta and type(Meta.Milestones) == "table" then
        local ownedCnt = 0
        for _, v in pairs(data.owned or {}) do if v then ownedCnt = ownedCnt + 1 end end
        local claimedMs = type(data.ms) == "table" and data.ms or {}
        for _, m in ipairs(Meta.Milestones) do
            if m.id and m.goal and ownedCnt >= m.goal and not claimedMs[m.id] then
                local rMs = safeInvoke("Claim", "milestone", m.id)
                if type(rMs) == "table" and rMs.ok then
                    addLog("Milestone: " .. tostring(m.id))
                end
            end
        end
    end

    -- Pixelmas Event: Auto-Claim Daily Quests + Bonus & Auto-Spin Crystal
    if todo["Pixelmas"] ~= false then
        local PixelmasMod = optRequire(Shared:FindFirstChild("Pixelmas"))
        if PixelmasMod then
            local pxOpen = false
            pcall(function()
                pxOpen = (type(PixelmasMod.Enabled) == "table" and PixelmasMod.Enabled.Get and PixelmasMod.Enabled:Get() == true)
                    and (type(PixelmasMod.IsOpen) ~= "function" or PixelmasMod.IsOpen(serverNow()) == true)
            end)
            if pxOpen then
                local secPerDay = tonumber(PixelmasMod.SecondsPerDay) or 86400
                local dayNum = math.floor(serverNow() / secPerDay)
                if type(PixelmasMod.Rows) == "function" then
                    local okRows, rows = pcall(PixelmasMod.Rows, data.quest, data.pixelmas, dayNum)
                    if okRows and type(rows) == "table" then
                        for idx, row in ipairs(rows) do
                            if type(row) == "table" and not row.claimed and (tonumber(row.progress) or 0) >= (tonumber(row.goal) or 1) then
                                local okC, cRes, cErr, cShards = pcall(function()
                                    local rf = Remotes:FindFirstChild("PixelmasClaim")
                                    if rf then return rf:InvokeServer(dayNum, idx) end
                                    return nil
                                end)
                                if okC and cRes then
                                    addLog("Pixelmas Quest #" .. tostring(idx) .. " (+" .. tostring(cShards or row.reward or 0) .. " Shards)")
                                    task.wait(1.2)
                                end
                            end
                        end
                    end
                end
                if cfg.PixelmasCrystal ~= false then
                    local pxTbl = type(data.pixelmas) == "table" and data.pixelmas or {}
                    local shards = tonumber(pxTbl.shards) or 0
                    local price = (type(PixelmasMod.CrystalPrice) == "function" and select(2, pcall(PixelmasMod.CrystalPrice))) or 200
                    price = tonumber(price) or 200
                    local spinCnt = 0
                    if shards >= price * 10 then spinCnt = 10
                    elseif shards >= price * 3 then spinCnt = 3
                    elseif shards >= price then spinCnt = 1 end
                    if spinCnt > 0 then
                        local opened = tonumber(pxTbl.opened) or 0
                        local okSp, spOk = pcall(function()
                            local rf = Remotes:FindFirstChild("PixelmasCrystal")
                            if rf then return rf:InvokeServer(spinCnt, opened, nil, price) end
                            return nil
                        end)
                        if okSp and spOk then
                            addLog("Pixelmas Crystal x" .. tostring(spinCnt) .. "!")
                        end
                    end
                end
            end
        end
    end
end

-- [3] Summon (Daily Free 10x Ticket + Normal 10x Summon respecting GemReserve)
local lastSummonAt = 0
local function doSummon(data)
    if not todo["Summon"] then return end
    if os.clock() - lastSummonAt < (Defs.SummonGap or 1.1) then return end

    -- 3A. สุ่มตั๋วฟรีรายวัน (10x ฟรีทุกวันเมื่อ FreeLeft <= 0)
    local freeLeft = 999
    if Defs.FreeLeft then
        local ok, fl = pcall(Defs.FreeLeft, data, serverNow())
        if ok and type(fl) == "number" then freeLeft = fl end
    end
    if freeLeft <= 0 then
        lastSummonAt = os.clock()
        local res = safeInvoke("Roll", 10, nil, "free")
        if type(res) == "table" and res.ok then
            addLog("Daily FREE 10x Summon!")
            return
        end
    end

    -- 3B. สุ่ม 10 ครั้งทุกครั้งที่เพชรพอ (รองรับทั้ง Standard และ Limited Banner เช่น The Queen's Hounds)
    local gems = tonumber(data.gems) or 0
    local reserve = tonumber(cfg.GemReserve) or 0
    local wantBanner = tostring(cfg.SummonBanner or "Standard")
    local lowerBanner = wantBanner:lower()
    local bannerId = nil
    local roll10Cost = tonumber(Defs.Roll10Cost) or 1000
    if lowerBanner ~= "standard" and lowerBanner ~= "normal" and lowerBanner ~= "" then
        local now = serverNow()
        local picked = nil
        if type(Defs.Banners) == "table" then
            for _, b in ipairs(Defs.Banners) do
                if type(b) == "table" and b.id and not b.disabled then
                    local isLive = true
                    if type(Defs.BannerLive) == "function" then
                        local okL, live = pcall(Defs.BannerLive, b, now)
                        if okL then isLive = live == true end
                    end
                    if isLive then
                        if lowerBanner == "limited" or lowerBanner == "secret" or lowerBanner == "event" then
                            if b.secret or (tostring(b.tag or ""):upper():find("LIMITED")) then
                                picked = b
                                if b.secret then break end
                            end
                        elseif tostring(b.id):lower() == lowerBanner or tostring(b.name or ""):lower():find(lowerBanner, 1, true) then
                            picked = b
                            break
                        end
                    end
                end
            end
        end
        if picked then
            bannerId = picked.id
            local singleCost = tonumber(picked.rollCost) or (tonumber(Defs.RollCost) or 100)
            roll10Cost = singleCost * 10
        end
    end
    if gems - reserve >= roll10Cost then
        lastSummonAt = os.clock()
        local res = bannerId and safeInvoke("Roll", 10, bannerId) or safeInvoke("Roll", 10)
        if type(res) == "table" and res.ok then
            currentActivity = bannerId and ("SUMMON " .. tostring(bannerId):upper()) or "SUMMONING x10"
        end
    end
end

-- [4] Smart Meta Team Builder (Update 3.2: Carry DPS + Team-Up Synergy + Healer/Reviver + Tank/Support)
local META_NAME_BONUS = {
    ["masked sovereign"]     = { role = "dps",     bonus = 520 },
    ["soul king"]            = { role = "dps",     bonus = 500 },
    ["contract queen"]       = { role = "dps",     bonus = 460 },
    ["stitched scythemaster"]= { role = "dps",     bonus = 450 },
    ["final moon fang"]      = { role = "dps",     bonus = 420 },
    ["sawtooth hound"]       = { role = "dps",     bonus = 350 },
    ["crimson hound"]        = { role = "dps",     bonus = 350 },
    ["number one hero"]      = { role = "dps",     bonus = 420 },
    ["crimson lioness"]      = { role = "dps",     bonus = 390 },
    ["absolute despair"]     = { role = "dps",     bonus = 360 },
    ["lion of pride"]        = { role = "dps",     bonus = 300 },
    ["devil's footprints"]   = { role = "dps",     bonus = 270 },
    ["sorcerer king"]        = { role = "dps",     bonus = 290 },
    ["golden gangstar"]      = { role = "healer",  bonus = 350 },
    ["silver princess"]      = { role = "healer",  bonus = 330 },
    ["surgeon pirate"]       = { role = "healer",  bonus = 220 },
    ["sky dragon slayer"]    = { role = "healer",  bonus = 210 },
    ["pure-white devil"]     = { role = "tank",    bonus = 310 },
    ["stone world scientist"]= { role = "support", bonus = 300 },
    ["ashen knight commander"]= { role = "tank",   bonus = 270 },
    ["white hawk"]           = { role = "support", bonus = 260 },
}

local META_SYNERGY_PAIRS = {
    ["soul king"]       = { "sorcerer king", "pure-white devil" },
    ["crimson lioness"] = { "devil's footprints", "ashen knight commander", "lion of pride" },
    ["lion of pride"]   = { "devil's footprints", "ashen knight commander", "crimson lioness" },
    ["number one hero"] = { "stone world scientist", "white hawk" },
    ["final moon fang"] = { "stone world scientist", "white hawk" },
}

local function classifyHero(id, def)
    local nm = string.lower(tostring((type(def) == "table" and def.name) or id or ""))
    local cls = string.lower(tostring((type(def) == "table" and (def.class or def.role)) or ""))
    local desc = string.lower(tostring((type(def) == "table" and (def.desc or def.special or def.passive)) or ""))
    local info = META_NAME_BONUS[nm]
    local role = (info and info.role) or nil
    local bonus = (info and info.bonus) or 0

    if not role then
        if string.find(cls, "heal") or string.find(desc, "revive") or string.find(desc, "heal all") or string.find(desc, "heals") then
            role = "healer"
        elseif string.find(cls, "tank") or string.find(cls, "guard") or string.find(desc, "taunt") then
            role = "tank"
        elseif string.find(cls, "supp") or string.find(desc, "armor break") or string.find(desc, "haste") then
            role = "support"
        else
            role = "dps"
        end
    end
    return role, bonus, nm
end

local function doBestTeam(data)
    if not todo["Best Team"] then return end
    local setTeamRemote = Remotes:FindFirstChild("SetTeam")
    if not setTeamRemote or type(data.owned) ~= "table" then return end

    local chars = Defs.Chars or {}
    local evoTbl = type(data.evo) == "table" and data.evo or {}
    local lvTbl = type(data.lv) == "table" and data.lv or {}
    local candidates = {}

    for id, ownedVal in pairs(data.owned) do
        if ownedVal and chars[id] then
            local def = chars[id]
            local rarity = tonumber(def.rarity) or 1
            local isSecret = (Defs.IsSecret and Defs.IsSecret(id)) and 1 or 0
            local isDivine = (Defs.LiveDivines and Defs.LiveDivines[id]) and 2 or 0
            local tierScore = (isDivine > 0 and 6) or (isSecret > 0 and 5) or rarity
            local evoBonus = evoTbl[id] == true and 0.45 or 0
            local pwr = tonumber(lvTbl[id]) or 1
            if Meta and Meta.CharPower then
                local okCP, cp = gameCall(Meta.CharPower, data, id)
                if okCP and type(cp) == "number" and cp > 0 then pwr = cp end
            end
            local role, metaBonus, lowerName = classifyHero(id, def)
            table.insert(candidates, {
                id = id,
                name = lowerName,
                role = role,
                classId = string.lower(tostring(def.class or "")),
                rawTier = tierScore,
                tier = tierScore + evoBonus,
                metaBonus = metaBonus,
                pwr = tonumber(pwr) or 0,
            })
        end
    end
    if #candidates == 0 then return end

    table.sort(candidates, function(a, b)
        local sa = a.tier * 1000 + a.metaBonus
        local sb = b.tier * 1000 + b.metaBonus
        if sa ~= sb then return sa > sb end
        if a.pwr ~= b.pwr then return a.pwr > b.pwr end
        return a.id < b.id
    end)

    local best4 = {}
    local pickedSet = {}
    local function pickCandidate(c)
        if not c or pickedSet[c.id] then return false end
        pickedSet[c.id] = true
        table.insert(best4, c.id)
        return true
    end

    local presetKey = string.lower(tostring(cfg.TeamPreset or (cfg.MetaTeam and "meta" or "power"))):gsub("[%s_%-]+", "")
    if presetKey == "fighter4" or presetKey == "fighter" or presetKey == "4fighter" then
        -- ทีมไฟเตอร์ 4 ตัวล้วน (คัดเฉพาะ def.class == "fighter" แรงสุด 4 ตัว -> ตีไว ชาร์จอัลติเต็มสปีด 1x!)
        for _, c in ipairs(candidates) do
            if #best4 >= 4 then break end
            if c.classId == "fighter" then
                pickCandidate(c)
            end
        end
        -- เผื่อไอดีใหม่ยังมี Fighter ไม่ครบ 4 ตัว -> เติมตัว DPS/พลังสูงสุดให้ครบ 4 ช่อง
        for _, c in ipairs(candidates) do
            if #best4 >= 4 then break end
            pickCandidate(c)
        end
    elseif (presetKey == "meta" or cfg.MetaTeam) and #candidates >= 4 then
        local topTier = candidates[1].rawTier

        -- Slot 1 & 2: Top 2 Carries (เน้น DPS ระดับสูงสุดก่อน)
        for _, c in ipairs(candidates) do
            if #best4 >= 2 then break end
            if c.role == "dps" or c.rawTier >= 5 then
                pickCandidate(c)
            end
        end
        while #best4 < 2 do
            for _, c in ipairs(candidates) do
                if pickCandidate(c) then break end
            end
        end

        -- หา Partner Synergy จากตัว Carry หลัก (เช่น Soul King + Sorcerer King, Lioness + Devil's Footprints)
        local wantedPartners = {}
        for _, pid in ipairs(best4) do
            local pdef = chars[pid]
            local pnm = string.lower(tostring((type(pdef) == "table" and pdef.name) or ""))
            local list = META_SYNERGY_PAIRS[pnm]
            if list then
                for _, partnerName in ipairs(list) do wantedPartners[partnerName] = true end
            end
        end

        -- Slot 3: เลือกตัว Synergy / Tank / Support ที่ระดับไม่ต่างจากตัวหลักเกิน 1 ขั้น (กันตัวกากดึงพลังตก)
        local bestFlex = nil
        for _, c in ipairs(candidates) do
            if not pickedSet[c.id] and c.rawTier >= math.max(2, topTier - 1) then
                if wantedPartners[c.name] then
                    bestFlex = c
                    break
                elseif not bestFlex and (c.role == "support" or c.role == "tank") then
                    bestFlex = c
                end
            end
        end
        if bestFlex then pickCandidate(bestFlex) end

        -- Slot 4: ใส่ Healer / Reviver ที่ดีที่สุด (ระดับไม่ต่ำกว่า topTier - 2) เพื่อให้ยืนครบ 10 บอสใน Boss Rush & Raid!
        local bestHealer = nil
        for _, c in ipairs(candidates) do
            if not pickedSet[c.id] and c.role == "healer" and c.rawTier >= math.max(2, topTier - 2) then
                bestHealer = c
                break
            end
        end
        if bestHealer then pickCandidate(bestHealer) end

        -- เติมช่องที่เหลือด้วยตัวที่คะแนนเมต้า+พลังสูงสุด
        for _, c in ipairs(candidates) do
            if #best4 >= 4 then break end
            pickCandidate(c)
        end
    else
        for i = 1, math.min(4, #candidates) do
            table.insert(best4, candidates[i].id)
        end
    end

    local cur = data.team or {}
    local changed = (#best4 ~= #cur)
    if not changed then
        for i, id in ipairs(best4) do
            if cur[i] ~= id then changed = true break end
        end
    end

    if changed then
        setTeamRemote:FireServer(best4)
        data.team = table.clone(best4)
        local tag = (presetKey == "fighter4" or presetKey == "fighter" or presetKey == "4fighter") and "Fighter x4 Team Updated!"
            or ((presetKey == "meta" or cfg.MetaTeam) and "Meta Team Updated!" or "Team updated (Best 4)")
        addLog(tag)
    end
end

-- [5] Upgrade Heroes (Awaken/Evolve + อัปเลเวลแบบสมดุลให้ทั้งทีม 4 ตัวโตไปพร้อมกัน)
local lastUpgradeAt = 0
local function doUpgradeHeroes(data)
    if not todo["Upgrade Heroes"] then return end
    if os.clock() - lastUpgradeAt < 8 then return end
    lastUpgradeAt = os.clock()

    local team = type(data.team) == "table" and data.team or {}
    local evoTbl = type(data.evo) == "table" and data.evo or {}
    local medalsTbl = type(data.medals) == "table" and data.medals or {}
    local oreNow = tonumber(data.ore) or 0

    -- 5A. Auto Craft Medal (ด้วย Ore) + Auto Awaken/Evolve ตัวในทีมที่ยังไม่ Evo (ไม่ต้องใช้ตัวซ้ำ!)
    for _, id in ipairs(team) do
        if not evoTbl[id] then
            -- 1. ถ้ายังไม่มี Medal และคราฟต์ด้วยแร่ได้ -> คราฟต์ Medal อัตโนมัติ!
            local haveMedal = (tonumber(medalsTbl[id]) or 0) > 0
            if not haveMedal and Defs.MedalCraftCost then
                local okMC, mCost = gameCall(Defs.MedalCraftCost, id)
                if okMC and type(mCost) == "number" and mCost > 0 and oreNow >= mCost then
                    local rCraft = safeInvoke("Evolve", id, "craftmedal")
                    if type(rCraft) == "table" and rCraft.ok then
                        oreNow = oreNow - mCost
                        haveMedal = true
                        addLog("Crafted Medal: " .. tostring(id))
                        task.wait(0.25)
                    end
                end
            end

            -- 2. เช็คเงื่อนไขพร้อม Awaken/Evolve แล้วกด Evo ให้ทันที!
            local canEvo = true
            if Defs.CanAwaken then
                local okCA, ca = gameCall(Defs.CanAwaken, data, id)
                canEvo = (okCA and ca == true) or haveMedal
            end
            if canEvo then
                local res = safeInvoke("Evolve", id)
                if type(res) == "table" and res.ok then
                    evoTbl[id] = true
                    addLog("Evolved/Awakened: " .. tostring(id))
                    task.wait(0.25)
                end
            end
        end
    end

    -- 5B. ใช้ XP Scroll อัปตัวในทีมที่ "เลเวลต่ำสุด" ก่อน (ทีมโตสมดุล ผ่าน Boss Rush/Raid ง่ายกว่าอัดตัวเดียว!)
    if Defs.LevelOf and type(data.scrolls) == "table" then
        local lowestId, lowestLv = nil, 999999
        for _, id in ipairs(team) do
            local okLv, lv, maxLv = pcall(Defs.LevelOf, data, id)
            if okLv and type(lv) == "number" and type(maxLv) == "number" and lv < maxLv then
                if lv < lowestLv then
                    lowestLv = lv
                    lowestId = id
                end
            end
        end
        if lowestId then
            for _, sKey in ipairs({ "l", "m", "s" }) do
                local have = tonumber(data.scrolls[sKey]) or 0
                if have > 0 then
                    local useN = math.min(have, 25)
                    local res = safeInvoke("Level", "scroll", lowestId, sKey, useN)
                    if type(res) == "table" and res.ok then
                        addLog("LvUp " .. lowestId .. " -> Lv." .. tostring(res.lv or lowestLv))
                        break
                    end
                end
            end
        end
    end
end

-- [6] Pets (ฟักไข่ตามการตั้งค่า + ใส่สัตว์เลี้ยงเมต้าดีสุด + ขายตัวซ้ำ SellSparePets)
local lastPetAt = 0
local function doPets(data)
    if not todo["Pets"] then return end
    if os.clock() - lastPetAt < 8 then return end
    lastPetAt = os.clock()

    local petBag = type(data.petBag) == "table" and data.petBag or {}
    local petCount = 0
    for _ in pairs(petBag) do petCount = petCount + 1 end
    local cap = (PetsMod and PetsMod.Cap and select(2, pcall(PetsMod.Cap, data))) or 100
    local room = math.max(0, (tonumber(cap) or 100) - petCount)

    -- 6A. ขายสัตว์เลี้ยงตัวซ้ำ (SellSparePets) โดยตรงที่เซิร์ฟเวอร์ (เซิร์ฟเวอร์เก็บตัวดีสุด+Shiny+Mythic+Secret ไว้ให้เสมอ)
    if cfg.SellSparePets and petCount >= 2 then
        local res = safeInvoke("Pet", "extras")
        if type(res) == "table" and res.ok and (tonumber(res.sold) or 0) > 0 then
            addLog("Sold " .. tostring(res.sold) .. " pets (+" .. fmtNum(res.gems or 0) .. "g)")
            room = room + (tonumber(res.sold) or 0)
        end
    end

    -- 6B. ฟักไข่ (เช็ค HatchBeastEggs & HatchWinterEggs ก่อน! ถ้า false จะดองไข่ไว้ขาย/เทรด)
    if room > 0 then
        local bEggs = tonumber(data.beastEggs) or 0
        local wEggs = tonumber(data.winterEggs) or 0
        local pEggs = tonumber(data.petEggs) or 0
        if cfg.HatchWinterEggs and wEggs > 0 then
            local n = math.min(wEggs, room, 10)
            local okW, wOk, _, wRes = pcall(function()
                local rf = Remotes:FindFirstChild("PixelmasCrystal")
                if rf then return rf:InvokeServer("winter_egg", wEggs, n) end
                return nil
            end)
            if okW and wOk then
                addLog("Hatched " .. n .. " Winter Egg")
                lastPetAt = 0
            end
        elseif cfg.HatchBeastEggs and bEggs > 0 then
            local n = math.min(bEggs, room, 10)
            local res = safeInvoke("Pet", "beast", n)
            if type(res) == "table" and res.results then
                addLog("Hatched " .. n .. " Beast Egg")
                lastPetAt = 0
            end
        elseif pEggs > 0 then
            local n = math.min(pEggs, room, 10)
            local res = safeInvoke("Pet", "hatch", n)
            if type(res) == "table" and res.results then
                addLog("Hatched " .. n .. " Pet Egg")
                lastPetAt = 0
            end
        end
    end

    -- 6C. ใส่ Pet เมต้าที่ดีที่สุดในกระเป๋า (Ten-Tails > Secret > Mythic > Stars > Shiny > ผลรวมค่า Stat Roll)
    local bestId, bestName, bestScore = nil, nil, -1
    for uid, p in pairs(petBag) do
        if type(p) == "table" then
            local key = tostring(p.k or p.t or "")
            local pdef = PetsMod and PetsMod.Def and PetsMod.Def(key)
            local r = (type(pdef) == "table" and tonumber(pdef.rarity)) or 1
            local pname = (type(pdef) == "table" and tostring(pdef.name or "")) or key
            local stars = tonumber(p.st or p.stars) or 0
            local shiny = (p.sh == true) and 1 or 0
            local stat = sumTbl(p.s)
            local metaPetBonus = (string.find(string.lower(key), "ten") or string.find(string.lower(pname), "ten%-tail") or key == "frost_chimera" or string.find(string.lower(pname), "frost chimera", 1, true)) and 50000 or 0
            local score = r * 100000 + metaPetBonus + stars * 10000 + shiny * 5000 + stat * 100
            local pid = p.id or p.uid or uid
            if score > bestScore then
                bestScore = score
                bestId = pid
                bestName = pname
            end
        end
    end
    if bestId and bestId ~= data.petId then
        local res = safeInvoke("Pet", "equip", bestId)
        if type(res) == "table" and res.ok then
            data.petId = bestId
            addLog("Pet -> " .. tostring(bestName))
        end
    end
end

-- [7] Smart Meta Gear (ให้คะแนนตรงสาย ATK/CRIT/SPD vs HP/DEF + อัปของ Epic+ ให้ทีมแรงขึ้น + ไม่ย่อย Mythic/Secret)
local salvageMap = { None = 0, Common = 1, Rare = 2, Epic = 3, Legendary = 4 }
local gradeRankMap = { D = 1, C = 2, B = 3, A = 4, S = 5, ["S+"] = 6, SS = 6, SSS = 7 }
local lastGearAt = 0

local function classifySecretGear(g)
    if type(g) ~= "table" then return nil end
    local gkey = tostring(g.t or g.k or g.id or "")
    local gkeyLow = string.lower(gkey)
    -- เช็คจาก ID จริงในเกมก่อน (แม่น 100% ไม่ปนกับเคียวอื่น)
    if gkeyLow == "eq_tw_scythe" then return "scythe" end
    if gkeyLow == "eq_rd_maw" then return "gun" end
    if gkeyLow == "eq_gl_staff" then return "staff" end
    if gkeyLow == "glacier_leash" then return "leash" end
    if gkeyLow == "eq_ow_mask" then return "owl" end
    if gkeyLow == "eq_sb_cannon" then return "cannon" end
    local gdef = nil
    if EquipMod then
        if type(EquipMod.Def) == "function" then
            local okD, d = pcall(EquipMod.Def, gkey)
            if okD and type(d) == "table" then gdef = d end
        elseif type(EquipMod.Defs) == "table" and type(EquipMod.Defs[gkey]) == "table" then
            gdef = EquipMod.Defs[gkey]
        end
    end
    local raw = string.lower(gkey .. " " .. tostring(g.name or "") .. " " .. tostring((gdef and gdef.name) or ""))
    if string.find(raw, "fused devil scythe", 1, true) then return "scythe" end
    if string.find(raw, "gun devil's maw", 1, true) or string.find(raw, "gun devil maw", 1, true) then return "gun" end
    if string.find(raw, "staff of seven jewels", 1, true) then return "staff" end
    if string.find(raw, "glacier leash", 1, true) then return "leash" end
    if string.find(raw, "owl empress", 1, true) or string.find(raw, "eq_ow_mask", 1, true) then return "owl" end
    if string.find(raw, "golden dragon cannon", 1, true) or string.find(raw, "eq_sb_cannon", 1, true) then return "cannon" end
    if (tonumber(g.r) or 0) >= 6 or (gdef and (tonumber(gdef.r or gdef.rarity) or 0) >= 6) then return "other_secret" end
    return nil
end

local function scoreGearForRole(g, role)
    if type(g) ~= "table" then return -1 end
    local r = tonumber(g.r) or 1
    local lv = tonumber(g.l) or 0
    local subBonus = 0
    if type(g.s) == "table" then
        for k, v in pairs(g.s) do
            local kl = string.lower(tostring(k))
            local nv = tonumber(v) or 0
            if role == "healer" or role == "tank" then
                if string.find(kl, "hp") or string.find(kl, "def") or string.find(kl, "spd") or string.find(kl, "haste") then
                    subBonus = subBonus + nv * 3
                else
                    subBonus = subBonus + nv
                end
            else
                if string.find(kl, "atk") or string.find(kl, "crit") or string.find(kl, "spd") or string.find(kl, "dmg") or string.find(kl, "spec") then
                    subBonus = subBonus + nv * 3
                else
                    subBonus = subBonus + nv
                end
            end
        end
    end
    return r * 10000 + lv * 350 + subBonus
end

local function doGear(data)
    if not todo["Gear"] and not todo["Upgrade Gear"] then return end
    if os.clock() - lastGearAt < 10 then return end
    lastGearAt = os.clock()

    local gearTbl = type(data.gear) == "table" and data.gear or {}
    local equipTbl = type(data.equip) == "table" and data.equip or {}
    local team = type(data.team) == "table" and data.team or {}
    local chars = Defs.Chars or {}

    local wornBy = {}
    for cid, slots in pairs(equipTbl) do
        if type(slots) == "table" then
            for _, gid in pairs(slots) do
                if gid then wornBy[gid] = cid end
            end
        end
    end

    -- 7A. ใส่อุปกรณ์ที่ดีที่สุดตรงสายลงช่องของทีม 4 ตัว
    if todo["Gear"] then
        for _, cid in ipairs(team) do
            local role = classifyHero(cid, chars[cid])
            local cSlots = type(equipTbl[cid]) == "table" and equipTbl[cid] or {}
            for slotIdx = 1, 3 do
                local curGid = cSlots[slotIdx]
                local curG = curGid and gearTbl[curGid]
                local curScore = curG and scoreGearForRole(curG, role) or -1

                local bestGid, bestSc = nil, curScore
                for gid, g in pairs(gearTbl) do
                    if type(g) == "table" and not wornBy[gid] then
                        local sc = scoreGearForRole(g, role)
                        if sc > bestSc then
                            local sameSlot = nil
                            if Meta and Meta.SameNameSlot then
                                local okSS, ss = gameCall(Meta.SameNameSlot, data, cid, gid)
                                if okSS then sameSlot = ss end
                            end
                            if not sameSlot or sameSlot == slotIdx then
                                bestSc = sc
                                bestGid = gid
                            end
                        end
                    end
                end
                if bestGid then
                    local res = safeInvoke("Gear", "equip", cid, slotIdx, bestGid)
                    if type(res) == "table" and res.ok then
                        wornBy[bestGid] = cid
                        if curGid then wornBy[curGid] = nil end
                        addLog("Meta Gear -> " .. cid)
                    end
                end
            end
        end

        -- 7B. ย่อยอุปกรณ์ที่ไม่ได้ใส่ (ล็อกความปลอดภัย: ห้ามย่อย Mythic 5+ / Secret / ของล็อก-ติดดาว / เกรดสูงกว่า SalvageMaxGrade เด็ดขาด!)
        local maxSalvage = math.min(4, salvageMap[tostring(cfg.SalvageGear or "None")] or 0)
        local maxGradeStr = string.upper(tostring(cfg.SalvageMaxGrade or "All"))
        local maxGradeRank = (maxGradeStr == "ALL" or maxGradeStr == "") and 99 or (gradeRankMap[maxGradeStr] or 4)
        if maxSalvage > 0 then
            local salvaged = 0
            for gid, g in pairs(gearTbl) do
                if type(g) == "table" and not wornBy[gid] and not g.lock and not g.fav and (tonumber(g.r) or 99) <= maxSalvage and not classifySecretGear(g) then
                    local gradeOk = true
                    if maxGradeRank < 99 and EquipMod and type(EquipMod.Grade) == "function" then
                        local okG, grObj = pcall(EquipMod.Grade, g)
                        local grId = okG and type(grObj) == "table" and string.upper(tostring(grObj.id or "")) or ""
                        local grRank = gradeRankMap[grId]
                        if (not grRank) or grRank > maxGradeRank then
                            gradeOk = false
                        end
                    end
                    if gradeOk then
                        local res = safeInvoke("Gear", "salvage", gid)
                        if type(res) == "table" and res.ok then
                            salvaged = salvaged + 1
                            if salvaged >= 10 then break end
                        end
                    end
                end
            end
            if salvaged > 0 then addLog("Salvaged " .. salvaged .. " gear") end
        end
    end

    -- 7C. อัปเกรดอุปกรณ์ที่ทีมใส่อยู่แบบฉลาด (เฉพาะชิ้นระดับ >= UpgradeGearMinRarity และเลเวล < UpgradeGearMaxLevel)
    if todo["Upgrade Gear"] then
        local minR = tonumber(cfg.UpgradeGearMinRarity) or 2
        local maxLv = tonumber(cfg.UpgradeGearMaxLevel) or 10
        local ore = tonumber(data.ore) or 0
        local gems = tonumber(data.gems) or 0
        if ore >= 50 or (gems - (tonumber(cfg.GemReserve) or 0) >= 2000) then
            local pickGid, pickScore = nil, -1
            for _, cid in ipairs(team) do
                local cSlots = type(equipTbl[cid]) == "table" and equipTbl[cid] or {}
                for _, gid in pairs(cSlots) do
                    local g = gid and gearTbl[gid]
                    if type(g) == "table" then
                        local gr = tonumber(g.r) or 1
                        local gl = tonumber(g.l) or 0
                        if gr >= minR and gl < maxLv then
                            -- อัปของ Rarity สูงสุดที่เลเวลยังต่ำก่อน
                            local prio = gr * 1000 - gl * 50
                            if prio > pickScore then
                                pickScore = prio
                                pickGid = gid
                            end
                        end
                    end
                end
            end
            if pickGid then
                local res = safeInvoke("Gear", "upgrade", pickGid)
                if type(res) == "table" and res.ok then
                    addLog("Upgraded Team Gear (+PWR)")
                end
            end
        end
    end
end

-- [8] Guild & Token Shop (รับของกิลด์ + ตีบอสกิลด์ + เคลมเควสกิลด์ + กวาดซื้อ Elemental Key ใน Guild Shop อัตโนมัติ)
local lastGuildAt = 0
local lastGuildBossAt = 0
local function doGuild(data)
    if not todo["Guild"] and not todo["Token Shop"] then return end
    if os.clock() - lastGuildAt < 30 then return end
    lastGuildAt = os.clock()

    if todo["Guild"] and data.guild and data.guild ~= "" then
        local r = safeInvoke("Guild", "claim")
        if type(r) == "table" and r.ok then addLog("Claimed Guild Reward!") end

        if GuildMod and type(GuildMod.Quests) == "table" then
            for _, q in ipairs(GuildMod.Quests) do
                if q.id then
                    local rq = safeInvoke("Guild", "quest", q.id)
                    if type(rq) == "table" and rq.ok then addLog("Guild Quest: " .. tostring(q.id)) end
                end
            end
        end

        -- ตีบอสกิลด์ + เคลมรางวัลบอสกิลด์อัตโนมัติ (คำสั่งจริงจาก GuildUI: bossclaim / bossstart)
        if os.clock() - lastGuildBossAt >= 90 then
            lastGuildBossAt = os.clock()
            local rbc = safeInvoke("Guild", "bossclaim")
            if type(rbc) == "table" and rbc.ok then addLog("Claimed Guild Boss Reward!") end
            local rbs = safeInvoke("Guild", "bossstart")
            if type(rbs) == "table" and rbs.ok then
                currentActivity = "GUILD BOSS"
                addLog("Guild Boss Fight (+Tokens)!")
            end
        end
    end

    -- Auto Token Shop: กวาดซื้อตามลำดับ cfg.GuildShopPriority (ค่าเริ่มต้น: Elemental Key ก่อน!)
    if todo["Token Shop"] and TokenShop then
        local buyRemote = Remotes:FindFirstChild("TokenShop") or Remotes:FindFirstChild("Shop")
        if buyRemote then
            local priorityIds = (type(cfg.GuildShopPriority) == "table" and #cfg.GuildShopPriority > 0)
                and cfg.GuildShopPriority
                or { "ekey", "egg", "mtoken", "crest", "scroll" }
            local boughtCount = 0
            for _, itemId in ipairs(priorityIds) do
                -- ซื้อซ้ำได้สูงสุด 5 ครั้งต่อรอบ (เช่น ซื้อ Elemental Key ทีเดียวหลายดอกถ้าเหรียญกิลด์พอ)
                for _ = 1, 5 do
                    local okB, res = pcall(buyRemote.InvokeServer, buyRemote, "buy", "guild", itemId)
                    if okB and type(res) == "table" and res.ok then
                        boughtCount = boughtCount + 1
                        addLog("Guild Shop: " .. tostring(itemId))
                        if boughtCount >= 5 then break end
                    else
                        break
                    end
                end
                if boughtCount >= 5 then break end
            end
        end
    end
end

-- [8B] Auto Bond Focus (สลับ Focus ตัวที่ Bond < Lv.8 เพื่อเก็บเพชรฟรี 5k/15k/25k เรื่อยๆ)
local lastBondAt = 0
local function doBond(data)
    if not todo["Bond"] or not BondMod then return end
    if os.clock() - lastBondAt < 20 then return end
    lastBondAt = os.clock()

    local function bondLv(id)
        if BondMod.LevelOf then
            local ok, lv = pcall(BondMod.LevelOf, data, id)
            if ok and type(lv) == "number" then return lv end
        end
        return 0
    end

    local cur = data.bondOn
    if cur and cur ~= "" and bondLv(cur) < 8 then
        return -- ตัวปัจจุบันยังไม่ครบ Lv.8 ปล่อยเก็บแต้มต่อ
    end

    -- หาตัวที่เรามีที่ Bond < 8 (เน้นตัวที่ใกล้ถึง Lv.8 หรืออยู่ในทีมก่อน)
    local bestId, bestLv = nil, -1
    for id, ownedVal in pairs(type(data.owned) == "table" and data.owned or {}) do
        if ownedVal then
            local lv = bondLv(id)
            if lv < 8 and lv > bestLv then
                bestLv = lv
                bestId = id
            end
        end
    end
    if bestId and bestId ~= cur then
        local res = safeInvoke("Bond", "focus", bestId)
        if type(res) == "table" and res.ok then
            data.bondOn = bestId
            addLog("Bond Focus -> " .. tostring(bestId))
        end
    end
end

-- [8C] Smart Auto Ramen Buff (กิน +ATK/HP/SPD ก่อนลุย Raid/Boss Rush/Elem Rush และ +GEMS ตอนฟาร์มปกติ)
local lastRamenAt = 0
local function isCombatModePriority(data)
    local pwr = getTeamPower(data)
    local margin = tonumber(cfg.ModePowerMargin) or 1.05
    if todo["Boss Rush"] and BossRush and type(BossRush.Rushes) == "table" and BossRush.Rushes[1] then
        local rl = (BossRush.RestLeft and select(2, pcall(BossRush.RestLeft, data.rushClearAt, serverNow()))) or 999
        local rec = (BossRush.RecPower and select(2, pcall(BossRush.RecPower, BossRush.Rushes[1], 1))) or 0
        if (tonumber(rl) or 999) <= 0 and pwr >= (tonumber(rec) or 0) * margin then return true end
    end
    if todo["Elemental Rush"] and (tonumber(data.elemKeys) or 0) > (tonumber(cfg.ElemKeyReserve) or 0) then return true end
    if todo["Raid"] and RaidMod and type(RaidMod.Diffs) == "table" and RaidMod.Diffs[1] then
        if pwr >= (tonumber(RaidMod.Diffs[1].rec) or 0) * margin then return true end
    end
    return false
end

local function doRamen(data)
    if not todo["Ramen"] or not RamenMod then return end
    if os.clock() - lastRamenAt < 25 then return end
    lastRamenAt = os.clock()

    local activeLeft = 0
    if RamenMod.Left then
        local ok, l = pcall(RamenMod.Left, data, serverNow())
        if ok and type(l) == "number" then activeLeft = l end
    elseif type(data.food) == "table" and tonumber(data.food.ends) then
        activeLeft = math.max(0, tonumber(data.food.ends) - serverNow())
    end
    if activeLeft > 30 then return end

    local combatMode = isCombatModePriority(data)
    local meals = {}
    for _, m in ipairs(type(RamenMod.Meals) == "table" and RamenMod.Meals or {}) do
        if type(m) == "table" and m.id then
            table.insert(meals, m)
        end
    end
    table.sort(meals, function(a, b)
        if combatMode then
            local ca = (tonumber(a.atk) or 0) * 2 + (tonumber(a.spd) or 0) * 2 + (tonumber(a.hp) or 0) + (tonumber(a.crit) or 0) * 2
            local cb = (tonumber(b.atk) or 0) * 2 + (tonumber(b.spd) or 0) * 2 + (tonumber(b.hp) or 0) + (tonumber(b.crit) or 0) * 2
            if ca ~= cb then return ca > cb end
            return (tonumber(a.gems) or 0) > (tonumber(b.gems) or 0)
        else
            local ga, gb = tonumber(a.gems) or 0, tonumber(b.gems) or 0
            if ga ~= gb then return ga > gb end
            return (tonumber(a.atk) or 0) > (tonumber(b.atk) or 0)
        end
    end)

    for _, m in ipairs(meals) do
        local have = (RamenMod.Food and select(2, pcall(RamenMod.Food, data, m.id))) or 0
        if (tonumber(have) or 0) >= 1 then
            local re = safeInvoke("Ramen", "eat", m.id, false)
            if type(re) == "table" and re.ok then
                addLog("Ate Ramen: " .. tostring(m.name or m.id))
                return
            end
        elseif RamenMod.MaxCook then
            local okC, canN = pcall(RamenMod.MaxCook, data, m.id)
            if okC and (tonumber(canN) or 0) >= 1 then
                local rc = safeInvoke("Ramen", "cook", m.id, 1)
                if type(rc) == "table" and rc.ok then
                    task.wait(0.3)
                    local re = safeInvoke("Ramen", "eat", m.id, false)
                    if type(re) == "table" and re.ok then
                        addLog("Cooked & Ate: " .. tostring(m.name or m.id))
                        return
                    end
                end
            end
        end
    end
end

-- [8D] Auto Tavern (เคลมภารกิจที่เสร็จแล้ว + ส่งทีมลงภารกิจใหม่)
local lastTavernAt = 0
local function doTavern(data)
    if not todo["Tavern"] or not Tavern then return end
    if os.clock() - lastTavernAt < 30 then return end
    lastTavernAt = os.clock()

    local nowT = (Tavern.Now and select(2, pcall(Tavern.Now))) or serverNow()

    -- 1. เคลมภารกิจที่เสร็จแล้ว
    local active = type(data.tavern) == "table" and (data.tavern.active or data.tavern.runs or data.tavern) or {}
    local busyFighters = {}
    for k, run in pairs(active) do
        if type(run) == "table" then
            local ends = tonumber(run.ends or run.endAt or run.doneAt)
            if ends and ends <= nowT then
                local rc = safeInvoke("Tavern", "collect", run.idx or k)
                if type(rc) == "table" and rc.ok then
                    addLog("Tavern Collected!")
                end
            elseif type(run.party) == "table" then
                for _, cid in ipairs(run.party) do busyFighters[cid] = true end
            end
        end
    end

    -- 2. ส่งทีมลงภารกิจใหม่ (ถ้ามีบอร์ดว่าง)
    if Tavern.Board and Tavern.Met then
        local uid = LocalPlayer and LocalPlayer.UserId or 0
        local okB, board = pcall(Tavern.Board, uid, data, nowT)
        if okB and type(board) == "table" then
            local ownedIds = {}
            for id, v in pairs(type(data.owned) == "table" and data.owned or {}) do
                if v and not busyFighters[id] then table.insert(ownedIds, id) end
            end
            for _, mission in ipairs(board) do
                if type(mission) == "table" and mission.idx and mission.size and #ownedIds >= mission.size then
                    local party = {}
                    for i = 1, mission.size do table.insert(party, ownedIds[i]) end
                    local okM, met = pcall(Tavern.Met, data, mission, party)
                    if okM and type(met) == "table" and met.full and met.all then
                        local rs = safeInvoke("Tavern", "send", mission.idx, party)
                        if type(rs) == "table" and rs.ok then
                            addLog("Tavern Sent: " .. tostring(mission.name or mission.idx))
                            for _, cid in ipairs(party) do busyFighters[cid] = true end
                            break
                        end
                    end
                end
            end
        end
    end
end

-- [8E] Smart Meta Crest Roll (ให้คะแนน Rarity + สเตตัสตรงสาย ATK/CRIT/SPD vs HP/DEF)
local lastCrestAt = 0
local function getCrestInfo(cVal, heroRole)
    local cKey = type(cVal) == "table" and (cVal.k or cVal.id or cVal.c) or cVal
    if type(cKey) ~= "string" or not CrestsMod then return 0, 0, nil end
    local cDef = (CrestsMod.Def and CrestsMod.Def(cKey)) or (CrestsMod.Defs and CrestsMod.Defs[cKey])
    if type(cDef) ~= "table" then return 0, 0, cKey end
    local r = tonumber(cDef.r) or 0
    local statBonus = 0
    local function addStats(tbl)
        if type(tbl) ~= "table" then return end
        for k, v in pairs(tbl) do
            local kl = string.lower(tostring(k))
            local nv = tonumber(v) or 0
            if heroRole == "healer" or heroRole == "tank" then
                if string.find(kl, "hp") or string.find(kl, "def") or string.find(kl, "spd") then
                    statBonus = statBonus + nv * 2
                else
                    statBonus = statBonus + nv * 0.5
                end
            else
                if string.find(kl, "atk") or string.find(kl, "crit") or string.find(kl, "spd") or string.find(kl, "dmg") then
                    statBonus = statBonus + nv * 2
                else
                    statBonus = statBonus + nv * 0.5
                end
            end
        end
    end
    addStats(cDef.s or cDef.stats or cDef)
    return r, r * 1000 + statBonus, cKey
end

local function doCrest(data)
    if not todo["Crest"] or not CrestsMod then return end

    local crestsTbl = type(data.crests) == "table" and data.crests or {}
    local chars = Defs.Chars or {}

    -- 1. ถ้ามีหน้าต่าง KEEP OLD / EQUIP NEW ค้างอยู่ (data.crestPending) ตัดสินใจด้วยคะแนนเมต้าทันที!
    if type(data.crestPending) == "table" and data.crestPending.c then
        local heroId = data.crestPending.f or data.crestPending.id
        local role = heroId and classifyHero(heroId, chars[heroId]) or "dps"
        local newR, newScore = getCrestInfo(data.crestPending.c, role)
        local oldScore = 0
        if heroId then
            local _, osSc = getCrestInfo(crestsTbl[heroId], role)
            oldScore = osSc or 0
        end
        if newScore > oldScore then
            local r = safeInvoke("Crest", "replace")
            if type(r) == "table" and r.ok then
                data.crestPending = nil
                addLog("Crest EQUIP NEW (R" .. newR .. ")")
            end
        else
            local r = safeInvoke("Crest", "keep")
            if type(r) == "table" and r.ok then
                data.crestPending = nil
            end
        end
        return
    end

    if os.clock() - lastCrestAt < 2.2 then return end

    local cost = tonumber(CrestsMod.RollCost) or 10
    if (tonumber(data.crestTokens) or 0) < cost then return end

    local stopR = tonumber(cfg.CrestStopRarity) or 4
    local team = type(data.team) == "table" and data.team or {}

    local pickId, pickR, pickScore, pickRole = nil, 999, 99999999, "dps"
    for _, cid in ipairs(team) do
        local role = classifyHero(cid, chars[cid])
        local curR, curSc = getCrestInfo(crestsTbl[cid], role)
        if curR < stopR and curSc < pickScore then
            pickR = curR
            pickScore = curSc
            pickId = cid
            pickRole = role
        end
    end

    if pickId then
        lastCrestAt = os.clock()
        local res = safeInvoke("Crest", "roll", pickId)
        if type(res) == "table" and res.ok and type(res.res) == "table" then
            local gotKey = res.res.c or res.res.k or res.res.id or res.res.crest
            local gotR, gotSc = getCrestInfo(gotKey, pickRole)
            if pickR > 0 then
                if gotSc > pickScore then
                    safeInvoke("Crest", "replace")
                    addLog("Meta Crest R" .. gotR .. " -> " .. tostring(pickId))
                else
                    safeInvoke("Crest", "keep")
                end
            elseif gotR >= stopR then
                addLog("Meta Crest R" .. gotR .. " -> " .. tostring(pickId))
            end
        end
    end
end
return {
    classifySecretGear = classifySecretGear,
    doRedeemCodes = doRedeemCodes,
    doClaimRewards = doClaimRewards,
    doSummon = doSummon,
    doBestTeam = doBestTeam,
    doUpgradeHeroes = doUpgradeHeroes,
    doPets = doPets,
    doGear = doGear,
    doGuild = doGuild,
    doBond = doBond,
    doRamen = doRamen,
    doTavern = doTavern,
    doCrest = doCrest,
}
end)()

-- [9] Smart Endgame Combat Modes Router (World Boss -> Boss Rush -> Story 4 Diffs -> Elemental Rush -> Raids -> Infinite)
local doModes = (function()
local lastModeCheck = 0
local raidBossCursor = 0
local lastStoryAttempt = nil
local storyFailCooldown = {}

local function isStoryCoolingDown(diff, stageIdx, curPower)
    local key = tostring(diff) .. ":" .. tostring(stageIdx)
    local cd = storyFailCooldown[key]
    if not cd then return false end
    -- ถ้าพลังทีมโตขึ้นอย่างน้อย +8% จากตอนแพ้ หรือหมดเวลาพักแล้ว ให้ปลดล็อกกลับมาลองใหม่ทันที!
    if curPower >= (cd.powerAtFail or 0) * 1.08 or os.clock() >= (cd.untilAt or 0) then
        storyFailCooldown[key] = nil
        return false
    end
    return true
end

local function pickNextStoryTarget(data, power)
    if not StoryMod or type(StoryMod.Stages) ~= "table" then return nil end
    local maxDiff = math.max(1, math.min(4, tonumber(cfg.StoryMaxDiff) or 4))
    local sMargin = tonumber(cfg.StoryPowerMargin) or 1.05
    local stageCount = #StoryMod.Stages

    -- รอบที่ 1: ไล่เก็บด่านที่ยังไม่เคยผ่าน (0 ดาว) ตั้งแต่ NORMAL -> HARD -> NIGHTMARE -> ABYSS
    for diff = 1, maxDiff do
        local okU, diffOk = pcall(StoryMod.DiffUnlocked, data, diff)
        if (diff == 1) or (okU and diffOk == true) then
            local okP, prog = pcall(StoryMod.Prog, data, diff)
            if okP and type(prog) == "table" then
                for s = 1, stageCount do
                    local stars = tonumber(prog[s]) or 0
                    if stars == 0 then
                        local okS, stUnlocked = pcall(StoryMod.Unlocked, prog, s)
                        if okS and stUnlocked == true and not isStoryCoolingDown(diff, s, power) then
                            local rec = (StoryMod.RecPower and select(2, pcall(StoryMod.RecPower, s, diff))) or 0
                            if power >= (tonumber(rec) or 0) * sMargin then
                                return diff, s, stars, false
                            end
                        end
                    end
                end
            end
        end
    end

    -- รอบที่ 2 (ถ้าเปิด StorySweep3Stars): ย้อนเก็บ 3 ดาวด่านที่ยังไม่เต็มเมื่อพลังเหนือกว่า +35%
    if cfg.StorySweep3Stars then
        for diff = 1, maxDiff do
            local okU, diffOk = pcall(StoryMod.DiffUnlocked, data, diff)
            if (diff == 1) or (okU and diffOk == true) then
                local okP, prog = pcall(StoryMod.Prog, data, diff)
                if okP and type(prog) == "table" then
                    for s = 1, stageCount do
                        local stars = tonumber(prog[s]) or 0
                        if stars > 0 and stars < 3 then
                            local okS, stUnlocked = pcall(StoryMod.Unlocked, prog, s)
                            if okS and stUnlocked == true and not isStoryCoolingDown(diff, s, power) then
                                local rec = (StoryMod.RecPower and select(2, pcall(StoryMod.RecPower, s, diff))) or 0
                                if power >= (tonumber(rec) or 0) * math.max(1.35, sMargin) then
                                    return diff, s, stars, true
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return nil
end

local function doModes(data)
    safeFire("Ready")
    safeFire("Special")

    -- จัดการหน้าเลือกหลังชนะบอสแต่ละหางใน Boss Rush (RushChoice: CONTINUE! vs QUIT & BANK) + หน้าสรุป (RushResult)
    -- เช็คทุก tick (1.2s) ไม่รอ modeGap 6 วิ เพื่อกด continue/quit ทันทีและกันหลุดเกิน BossRushStopAt!
    local stopRushAt = tonumber(cfg.BossRushStopAt) or 0
    if BossRushUI and type(BossRushUI.InRush) == "function" then
        local okInR, inRush = pcall(BossRushUI.InRush)
        if okInR and inRush == true then
            local winMod = ClientUI.Windows
            local rushResultOpen = winMod and type(winMod.IsOpen) == "function" and select(2, pcall(winMod.IsOpen, "RushResult")) == true
            if rushResultOpen then
                safeInvoke("Rush", "leave")
                activeModeAttempt = nil
                return
            end
            local rushChoiceOpen = winMod and type(winMod.IsOpen) == "function" and select(2, pcall(winMod.IsOpen, "RushChoice")) == true
            if rushChoiceOpen then
                local clearedStage = 0
                pcall(function()
                    local pg = LocalPlayer:FindFirstChild("PlayerGui")
                    local rb = pg and pg:FindFirstChild("RollBrawl")
                    local hud = (rb and rb:FindFirstChild("HUD")) or (pg and pg:FindFirstChild("HUD"))
                    local rc = hud and hud:FindFirstChild("RushChoice", true)
                    if rc then
                        for _, d in ipairs(rc:GetDescendants()) do
                            if d:IsA("TextLabel") and d.Visible then
                                local t = tostring(d.Text or "")
                                local a, b = t:match("BEAST%s+(%d+)%s*/%s*(%d+)%s+DOWN")
                                if not a then a, b = t:match("(%d+)%s*/%s*(%d+)") end
                                if a and b and tonumber(b) == 10 then
                                    clearedStage = tonumber(a) or 0
                                    break
                                end
                            end
                        end
                    end
                end)
                if stopRushAt >= 1 and stopRushAt <= 9 and clearedStage >= stopRushAt then
                    addLog("Boss Rush cleared " .. tostring(clearedStage) .. "/10 -> QUIT & BANK Gems!")
                    safeInvoke("Rush", "quit")
                    task.wait(0.35)
                    safeInvoke("Rush", "leave")
                    activeModeAttempt = nil
                else
                    safeInvoke("Rush", "continue")
                end
                return
            end
            return
        end
    end

    local modeGap = (cfg.ModeName == "RAID HUNTER" or cfg.ModeName == "GEM FARMER") and 1.2 or 6
    if os.clock() - lastModeCheck < modeGap then return end
    lastModeCheck = os.clock()

    -- ถ้ากำลังสู้อยู่ใน Story / Boss Rush / Raid / Elem Rush / Guild Boss ให้รอจนจบไฟต์ก่อน!
    if isInSpecialMode() then
        return
    end

    local power = getTeamPower(data)
    local margin = tonumber(cfg.ModePowerMargin) or 1.05

    -- ตรวจผลการลง Story รอบล่าสุด: ถ้าจบไฟต์แล้วดาวไม่เพิ่ม = ตีไม่ผ่าน -> ติดคูลดาวน์แล้วถอยไปฟาร์มปั้นทีมทันที!
    if lastStoryAttempt and StoryMod and StoryMod.Prog then
        local elapsed = os.clock() - (lastStoryAttempt.startedAt or 0)
        if elapsed >= 5 then
            local okP, progNow = pcall(StoryMod.Prog, data, lastStoryAttempt.diff)
            local starsNow = (okP and type(progNow) == "table" and tonumber(progNow[lastStoryAttempt.stage])) or 0
            if starsNow <= (lastStoryAttempt.starsBefore or 0) then
                local failCd = tonumber(cfg.StoryFailCooldown) or 600
                local fKey = tostring(lastStoryAttempt.diff) .. ":" .. tostring(lastStoryAttempt.stage)
                storyFailCooldown[fKey] = {
                    untilAt = os.clock() + failCd,
                    powerAtFail = lastStoryAttempt.powerAtTry or power,
                }
                addLog("Story " .. tostring(lastStoryAttempt.label) .. " failed -> Back to farming!")
            else
                addLog("Cleared Story " .. tostring(lastStoryAttempt.label) .. " (" .. starsNow .. "★)!")
            end
            lastStoryAttempt = nil
        end
    end

    -- 9A. World Boss (เปิดถุง + ตีทุกครั้งที่เกิด)
    if todo["World Boss"] and WorldBoss then
        if (tonumber(data.lootBags) or 0) > 0 then
            local rb = safeInvoke("WorldBoss", "openbag")
            if type(rb) == "table" and rb.ok then addLog("Opened World Boss Bag!") end
        end
        local wbUp = false
        if WorldBoss.Up and Tavern and Tavern.Now then
            local ok, u = pcall(WorldBoss.Up, Tavern.Now())
            if ok and u then wbUp = true end
        end
        if wbUp then
            local rf = safeInvoke("WorldBoss", "fight")
            if type(rf) == "table" and rf.ok then
                currentActivity = "WORLD BOSS"
                addLog("Joined World Boss!")
                return
            end
        end
    end

    -- 9B. Story ครบทั้ง 4 ความยาก (มาก่อน Boss Rush/Raid เพื่อกวาดเพชรฟรี ~1.47M + ไข่ Pet Egg + เกียร์ต้นเกมให้ครบก่อน!)
    -- ถ้าด่านถัดไปพลังไม่พอ หรือตีไม่ผ่าน จะข้ามลงไปฟาร์ม Infinite + สุ่มหาตัวอัปทีมทันที!
    if todo["Story"] and StoryMod and type(StoryMod.Stages) == "table" then
        local pickDiff, pickStage, starsBefore, isSweep = pickNextStoryTarget(data, power)
        if pickDiff and pickStage then
            local rs = safeInvoke("Story", "start", pickStage, pickDiff)
            if type(rs) == "table" and rs.ok then
                local stObj = StoryMod.Stages[pickStage]
                local dObj = type(StoryMod.Diffs) == "table" and StoryMod.Diffs[pickDiff] or nil
                local stCode = tostring((stObj and stObj.code) or pickStage)
                local dName = tostring((dObj and dObj.name) or ("D" .. pickDiff))
                local label = stCode .. " [" .. dName .. "]"
                lastStoryAttempt = {
                    diff = pickDiff,
                    stage = pickStage,
                    starsBefore = starsBefore,
                    startedAt = os.clock(),
                    powerAtTry = power,
                    label = label,
                }
                currentActivity = (isSweep and "STORY 3★ " or "STORY ") .. label
                addLog((isSweep and "Story 3★ -> " or "Story -> ") .. label)
                return
            end
        end
    end

    -- 9C. Boss Rush (เช็คพลังเทียบ "บอสตัวสุดท้าย 10/10" ~92K PWR เพื่อการันตีเคลียร์ครบได้ Beast Egg ชั่วโมงละ 1 ฟอง!)
    if todo["Boss Rush"] and BossRush and type(BossRush.Rushes) == "table" then
        local restLeft = 0
        if BossRush.RestLeft then
            local ok, rl = gameCall(BossRush.RestLeft, data.rushClearAt, serverNow())
            if ok and type(rl) == "number" then restLeft = rl end
        end
        if restLeft <= 0 then
            for idx = #BossRush.Rushes, 1, -1 do
                local rush = BossRush.Rushes[idx]
                if type(rush) == "table" and rush.id then
                    local brKey = "bossrush:" .. tostring(rush.id)
                    if not isModeCoolingDown(brKey, power) then
                        local maxBosses = (type(rush.bosses) == "table" and #rush.bosses > 0) and #rush.bosses or 10
                        local checkBossIdx = (stopRushAt >= 1 and stopRushAt < maxBosses) and stopRushAt or maxBosses
                        local rec = (BossRush.RecPower and select(2, gameCall(BossRush.RecPower, rush, checkBossIdx))) or tonumber(rush.rec) or 0
                        if power >= (tonumber(rec) or 0) * margin then
                            local rr = safeInvoke("Rush", "start", rush.id)
                            if type(rr) == "table" and rr.ok then
                                activeModeAttempt = { key = brKey, powerAtTry = power, startedAt = os.clock() }
                                currentActivity = "BOSS RUSH"
                                addLog("Started Boss Rush (" .. tostring(rush.name or rush.id) .. ")")
                                return
                            end
                        end
                    end
                end
            end
        end
    end

    -- 9D. Elemental Rush (Remote จริง: Remotes.Elem | ลงฟรีตามโควต้ารายวัน WinsLeft > 0 หรือใช้กุญแจเฉพาะเมื่อ elemKeys > ElemKeyReserve!)
    local elemKeyReserve = tonumber(cfg.ElemKeyReserve) or 0
    if todo["Elemental Rush"] and ElemRush and Remotes:FindFirstChild("Elem") then
        local ElementsMod = optRequire(Shared:FindFirstChild("Elements"))
        local elemKeysNow = (PetsMod and PetsMod.Eggs and select(2, pcall(PetsMod.Eggs, data, "ekey"))) or tonumber(data.elemKeys) or 0
        local recElem = tonumber(ElemRush.Rec) or 0
        if power >= recElem * margin then
            for _, bKey in ipairs(type(ElemRush.List) == "table" and ElemRush.List or {}) do
                local freeWins = (ElemRush.WinsLeft and select(2, pcall(ElemRush.WinsLeft, data, bKey, data.day))) or 0
                local canAfford = (tonumber(freeWins) or 0) > 0 or (tonumber(elemKeysNow) or 0) > elemKeyReserve
                local teamOk = true
                if ElementsMod and ElemRush.TeamOk and ElemRush.TeamOf then
                    local okT, okEnter = pcall(ElemRush.TeamOk, data, bKey, ElementsMod, ElemRush.TeamOf(data, bKey))
                    teamOk = okT and okEnter == true
                end
                if canAfford and teamOk then
                    local re = safeInvoke("Elem", "start", bKey)
                    if type(re) == "table" and re.ok then
                        currentActivity = "ELEM RUSH (" .. tostring(bKey) .. ")"
                        addLog("Started Elemental Rush: " .. tostring(bKey))
                        return
                    end
                end
            end
        end
    end

    -- 9E-0. Pixelmas Event: Krampus Winter Raid (Remote จริง: Raid:InvokeServer("soloWinter", diff, "krampus") -> "start")
    if todo["Krampus"] and RaidMod then
        local pxOk = false
        pcall(function()
            local PixelmasMod = optRequire(Shared:FindFirstChild("Pixelmas"))
            pxOk = PixelmasMod and type(PixelmasMod.Enabled) == "table" and PixelmasMod.Enabled:Get() == true
                and type(RaidMod.KrampusEnabled) == "table" and RaidMod.KrampusEnabled:Get() == true
        end)
        if pxOk then
            local wantDiff = tonumber(cfg.KrampusDiff) or 0
            local bestKDiff = nil
            local diffStart = (wantDiff >= 1 and wantDiff <= 3) and wantDiff or 3
            local diffEnd = (wantDiff >= 1 and wantDiff <= 3) and wantDiff or 1
            for d = diffStart, diffEnd, -1 do
                local rec = (type(RaidMod.Rec) == "function" and select(2, pcall(RaidMod.Rec, "krampus", d))) or (d == 1 and 35000 or (d == 2 and 81000 or 158000))
                if power >= (tonumber(rec) or 0) * margin then
                    bestKDiff = d
                    break
                end
            end
            if bestKDiff then
                local kCdKey = "krampus:" .. tostring(bestKDiff)
                if not isModeCoolingDown(kCdKey, power) then
                    local rc = safeInvoke("Raid", "soloWinter", bestKDiff, "krampus")
                    if type(rc) == "table" and rc.ok then
                        task.wait(0.2)
                        local rs = safeInvoke("Raid", "start")
                        if not (type(rs) == "table" and rs.ok) then
                            task.wait(0.4)
                            rs = safeInvoke("Raid", "start")
                        end
                        if type(rs) == "table" and rs.ok then
                            activeModeAttempt = { key = kCdKey, powerAtTry = power, startedAt = os.clock() }
                            local dName = (bestKDiff == 1 and "NORMAL") or (bestKDiff == 2 and "NIGHTMARE") or "BLIZZARD"
                            currentActivity = "KRAMPUS RAID (" .. dName .. ")"
                            addLog("Krampus Raid [" .. dName .. "]")
                            return
                        else
                            safeInvoke("Raid", "leave")
                        end
                    end
                end
            end
        end
    end

    -- 9E. Raids (ใช้ Raid.List จริง = raid_gun [Gun Devil's Maw], rb_golem [Staff of Seven Jewels], rb_twin [Fused Devil Scythe]!)
    if todo["Raid"] and RaidMod and type(RaidMod.Diffs) == "table" then
        local rawBosses = {}
        local seenB = {}
        local function pushRaidBoss(key, obj)
            if not key or key == "" or seenB[key] then return end
            seenB[key] = true
            local bObj = obj or (type(RaidMod.Bosses) == "table" and RaidMod.Bosses[key]) or nil
            local name = (type(bObj) == "table" and tostring(bObj.name or key)) or tostring(key)
            local diffs = (type(bObj) == "table" and type(bObj.diffs) == "table" and bObj.diffs) or RaidMod.Diffs
            table.insert(rawBosses, { key = key, name = name, diffs = diffs })
        end
        -- ลำดับ Raid จริงของเกมอยู่ใน RaidMod.List / RaidMod.Order (raid_gun, rb_golem, rb_twin)
        local ordered = RaidMod.List or RaidMod.Order
        if type(ordered) == "table" and #ordered > 0 then
            for _, bk in ipairs(ordered) do
                if type(bk) == "string" then pushRaidBoss(bk, nil)
                elseif type(bk) == "table" then pushRaidBoss(bk.id or bk.key, bk) end
            end
        elseif type(RaidMod.Bosses) == "table" then
            for k, b in pairs(RaidMod.Bosses) do
                if type(b) == "table" then pushRaidBoss(b.id or b.key or k, b) end
            end
        end
        if #rawBosses == 0 and RaidMod.BossKey then
            pushRaidBoss(RaidMod.BossKey, nil)
        end

        -- กรองตาม cfg.RaidBosses (ถ้าตั้งเป็นตารางชื่อบอส เช่น {"Twin Devils", "Gun Devil"} จะวนเฉพาะบอสนั้น)
        local targetBosses = rawBosses
        if type(cfg.RaidBosses) == "table" and #cfg.RaidBosses > 0 then
            local filtered = {}
            for _, b in ipairs(rawBosses) do
                local hay = string.lower(tostring(b.key) .. " " .. tostring(b.name))
                for _, want in ipairs(cfg.RaidBosses) do
                    if string.find(hay, string.lower(tostring(want)), 1, true) then
                        table.insert(filtered, b)
                        break
                    end
                end
            end
            if #filtered > 0 then targetBosses = filtered end
        end

        if #targetBosses > 0 then
            local startIdx = (raidBossCursor % #targetBosses) + 1
            for offset = 0, #targetBosses - 1 do
                local idx = ((startIdx - 1 + offset) % #targetBosses) + 1
                local b = targetBosses[idx]
                local diffs = type(b.diffs) == "table" and b.diffs or RaidMod.Diffs
                local minRaidDiff = math.max(1, tonumber(cfg.RaidMinDiff) or 2)
                local maxRaidDiff = math.min(#diffs, math.max(minRaidDiff, tonumber(cfg.RaidMaxDiff) or #diffs))
                local bestDiff = nil
                for d = maxRaidDiff, minRaidDiff, -1 do
                    local rec = tonumber(diffs[d] and diffs[d].rec) or 0
                    if power >= rec * margin then
                        bestDiff = d
                        break
                    end
                end
                if bestDiff then
                    local raidCdKey = "raid:" .. tostring(b.key) .. ":" .. tostring(bestDiff)
                    if not isModeCoolingDown(raidCdKey, power) then
                        -- ถ้ามีปาร์ตี้เรดค้างอยู่ ลองกด start ก่อน ถ้าไม่ได้ให้ leave ปิดปาร์ตี้ค้างทันที!
                        if RaidUI and type(RaidUI.Party) == "function" then
                            local okP, hasParty = pcall(RaidUI.Party)
                            if okP and hasParty then
                                local rs0 = safeInvoke("Raid", "start")
                                if type(rs0) == "table" and rs0.ok then
                                    addLog("Resumed Raid Party!")
                                    return
                                end
                                safeInvoke("Raid", "leave")
                                task.wait(0.25)
                            end
                        end
                        local rc = safeInvoke("Raid", "create", bestDiff, b.key)
                        if type(rc) == "table" and rc.ok then
                            task.wait(0.2)
                            local rs = safeInvoke("Raid", "start")
                            if not (type(rs) == "table" and rs.ok) then
                                task.wait(0.4)
                                rs = safeInvoke("Raid", "start")
                            end
                            if type(rs) == "table" and rs.ok then
                                raidBossCursor = idx
                                activeModeAttempt = { key = raidCdKey, powerAtTry = power, startedAt = os.clock() }
                                local dName = tostring((diffs[bestDiff] and diffs[bestDiff].name) or bestDiff)
                                currentActivity = "RAID: " .. b.name .. " (" .. dName .. ")"
                                addLog("Raid -> " .. b.name .. " [" .. dName .. "]")
                                return
                            else
                                safeInvoke("Raid", "leave")
                            end
                        end
                    end
                end
            end
        end
    end

    -- 9F. Infinite Farm (ตัวสำรองเมื่อยังไม่มีด่าน Story/Raid ที่ผ่านได้ — ฟาร์มเพชร+เลเวล+สุ่มหาตัวอัปทีม!)
    currentActivity = "INFINITE FARM"
end
return doModes
end)()

--// ====================================================================
--// 3.5 WEB DASHBOARD TELEMETRY SYNC (SLEEP HUB ITEM CHECKER)
--// ====================================================================
local webSyncLoggedOk = false
local function getHttpRequestFn()
    if typeof(request) == "function" then return request end
    if typeof(http_request) == "function" then return http_request end
    if type(syn) == "table" and typeof(syn.request) == "function" then return syn.request end
    if type(fluxus) == "table" and typeof(fluxus.request) == "function" then return fluxus.request end
    if type(http) == "table" and typeof(http.request) == "function" then return http.request end
    return nil
end

local function sendWebTelemetry(data)
    local wd = cfg.WebDashboard
    if type(wd) ~= "table" or not wd.Enabled then return end
    local url = tostring(wd.Url or ""):gsub("#.*$", ""):gsub("/+$", "")
    if url == "" then return end
    if not string.find(url, "/api/", 1, true) then
        url = url .. "/api/log"
    end
    local reqFn = getHttpRequestFn()
    if not reqFn then return end

    local owned = type(data.owned) == "table" and data.owned or {}
    local dupes = type(data.dupes) == "table" and data.dupes or {}
    local evoTbl = type(data.evo) == "table" and data.evo or {}
    local lvTbl = type(data.lv) == "table" and data.lv or {}
    local awkTbl = type(data.awaken) == "table" and data.awaken or (type(data.awk) == "table" and data.awk or {})
    local chars = Defs.Chars or {}

    local function extractAssetNum(key)
        if not Assets or type(Assets.Id) ~= "function" or not key or key == "" then return "" end
        local okA, raw = pcall(Assets.Id, tostring(key))
        if not okA or type(raw) ~= "string" then return "" end
        return tostring(raw:match("(%d+)") or "")
    end

    local teamSet = {}
    local team = type(data.team) == "table" and data.team or {}
    for i = 1, 4 do
        if team[i] then teamSet[team[i]] = true end
    end

    local divSet, secSet = {}, {}
    if type(Defs.LiveDivines) == "table" then
        for _, id in ipairs(Defs.LiveDivines) do divSet[id] = true end
    end
    if type(Defs.Secret) == "table" and type(Defs.Secret.keys) == "table" then
        for _, id in ipairs(Defs.Secret.keys) do secSet[id] = true end
    end
    local function getEffectiveRarity(id, def)
        if divSet[id] then return 6 end
        if secSet[id] then return 5 end
        local r = (type(def) == "table" and tonumber(def.rarity)) or 1
        return r
    end

    local totalCharsCount = 0
    for _ in pairs(chars) do totalCharsCount = totalCharsCount + 1 end
    if totalCharsCount == 0 then totalCharsCount = 1 end

    local ownedCnt = 0
    local rarities = { divine = 0, secret = 0, mythic = 0, legendary = 0, epic = 0, rare = 0 }
    local tradeableUnits = {}
    local allCharsArr = {}
    local seenCharIds = {}
    for id, isOwned in pairs(owned) do
        if isOwned then
            seenCharIds[id] = true
            ownedCnt = ownedCnt + 1
            local def = chars[id]
            local r = getEffectiveRarity(id, def)
            if r >= 6 then rarities.divine = rarities.divine + 1
            elseif r == 5 then rarities.secret = rarities.secret + 1
            elseif r == 4 then rarities.mythic = rarities.mythic + 1
            elseif r == 3 then rarities.legendary = rarities.legendary + 1
            elseif r == 2 then rarities.epic = rarities.epic + 1
            else rarities.rare = rarities.rare + 1 end

            local dCnt = tonumber(dupes[id]) or 0
            local stackCnt = (PetsMod and PetsMod.Eggs and select(2, pcall(PetsMod.Eggs, data, "sc_" .. id))) or 0
            stackCnt = tonumber(stackCnt) or 0
            local isEvo = evoTbl[id] == true
            local lvVal = tonumber(lvTbl[id]) or 1
            local starsVal = tonumber(awkTbl[id]) or (isEvo and 5 or math.min(5, dCnt))
            local imgKey = (isEvo and type(def) == "table" and def.evo and def.evo ~= "") and def.evo or id
            local aid = extractAssetNum(imgKey)
            if aid == "" then aid = extractAssetNum(id) end

            table.insert(allCharsArr, {
                id = id,
                name = (type(def) == "table" and def.name) or id,
                lv = lvVal,
                r = r,
                st = starsVal,
                cnt = dCnt + 1 + stackCnt,
                tr = stackCnt > 0 and stackCnt or (r >= 5 and dCnt or 0),
                eq = teamSet[id] == true,
                evo = isEvo,
                aid = aid,
            })

            if r >= 4 then
                table.insert(tradeableUnits, {
                    id = id,
                    name = (type(def) == "table" and def.name) or id,
                    rarity = r,
                    count = dCnt + 1 + stackCnt,
                    tradeable = stackCnt > 0 and stackCnt or dCnt,
                })
            end
        end
    end
    -- รวมตัวลับ Tradeable ที่อยู่ในกระเป๋า Stack (sc_<id>) แม้ยังไม่เปิดลงสมุด owned (สแกนไดนามิกจาก PetsMod.Stacks / SecretStacks!)
    local secretCheckMap = {}
    for _, scId in ipairs({ "soulking", "maskking", "contractqueen", "scythemaster", "moonfang", "herox", "lioness", "despair" }) do
        secretCheckMap[scId] = true
    end
    if PetsMod then
        if type(PetsMod.SecretStacks) == "table" then
            for cid, entry in pairs(PetsMod.SecretStacks) do
                local idStr = (type(entry) == "table" and entry.char) or cid
                if type(idStr) == "string" and idStr ~= "" then secretCheckMap[idStr] = true end
            end
        end
        if type(PetsMod.Stacks) == "table" then
            for _, entry in ipairs(PetsMod.Stacks) do
                if type(entry) == "table" and type(entry.char) == "string" and entry.char ~= "" then
                    secretCheckMap[entry.char] = true
                end
            end
        end
    end
    for scId in pairs(secretCheckMap) do
        if not seenCharIds[scId] then
            local stackCnt = (PetsMod and PetsMod.Eggs and select(2, pcall(PetsMod.Eggs, data, "sc_" .. scId))) or tonumber(data["sc_" .. scId]) or 0
            stackCnt = tonumber(stackCnt) or 0
            if stackCnt > 0 then
                local def = chars[scId]
                local r = getEffectiveRarity(scId, def)
                table.insert(allCharsArr, {
                    id = scId,
                    name = (type(def) == "table" and def.name) or scId,
                    lv = 1,
                    r = r,
                    st = 0,
                    cnt = stackCnt,
                    tr = stackCnt,
                    eq = false,
                    evo = false,
                    aid = extractAssetNum(scId),
                })
            end
        end
    end
    table.sort(allCharsArr, function(a, b)
        if a.r ~= b.r then return a.r > b.r end
        if a.eq ~= b.eq then return a.eq end
        if a.lv ~= b.lv then return a.lv > b.lv end
        return a.cnt > b.cnt
    end)
    if #allCharsArr > 100 then
        local trimmed = {}
        for i = 1, 100 do trimmed[i] = allCharsArr[i] end
        allCharsArr = trimmed
    end
    table.sort(tradeableUnits, function(a, b)
        if a.rarity ~= b.rarity then return a.rarity > b.rarity end
        return a.count > b.count
    end)

    local function targetCount(id)
        local stackCnt = (PetsMod and PetsMod.Eggs and select(2, pcall(PetsMod.Eggs, data, "sc_" .. id))) or 0
        local ownedBase = owned[id] and ((tonumber(dupes[id]) or 0) + 1) or 0
        return ownedBase + (tonumber(stackCnt) or 0)
    end

    local teamArr = {}
    for i = 1, 4 do
        local id = team[i]
        if id then
            local def = chars[id]
            table.insert(teamArr, {
                id = id,
                name = (type(def) == "table" and def.name) or id,
                lv = tonumber(lvTbl[id]) or 1,
                rarity = getEffectiveRarity(id, def),
                evo = evoTbl[id] == true,
            })
        end
    end

    local petBag = type(data.petBag) == "table" and data.petBag or {}
    local petsCount = 0
    local petTargets = { dragon = 0, queen = 0, tentails = 0, frostchimera = 0, mythic = 0 }
    local equippedPetObj = nil
    local rarePetsMap = {}
    local allPetsMap = {}
    for uid, p in pairs(petBag) do
        if type(p) == "table" then
            petsCount = petsCount + 1
            local pkey = tostring(p.k or p.t or "")
            local pdef = (PetsMod and PetsMod.Def and select(2, gameCall(PetsMod.Def, pkey))) or nil
            local pr = (type(pdef) == "table" and tonumber(pdef.rarity)) or 1
            local pname = (type(pdef) == "table" and pdef.name) or pkey
            local pstars = tonumber(p.st or p.stars) or 1
            local pshiny = p.sh == true
            local isEqPet = (data.petId and data.petId ~= "" and (p.id == data.petId or p.uid == data.petId or uid == data.petId)) == true
            local pImgKey = (type(pdef) == "table" and (pdef.img or pdef.icon)) or pkey
            local pAid = extractAssetNum(pImgKey)
            if pAid == "" then pAid = extractAssetNum(pkey) end

            local pLow = string.lower(pkey .. " " .. tostring(pname))
            if pkey == "pet_dragon" or string.find(pLow, "wish dragon", 1, true) then
                petTargets.dragon = petTargets.dragon + 1
            elseif pkey == "pet_queen" or string.find(pLow, "cursed queen", 1, true) then
                petTargets.queen = petTargets.queen + 1
            elseif pkey == "pet_bj_ten" or string.find(pLow, "ten%-tail") or string.find(pLow, "tentail", 1, true) then
                petTargets.tentails = petTargets.tentails + 1
            elseif pkey == "frost_chimera" or string.find(pLow, "frost chimera", 1, true) then
                petTargets.frostchimera = petTargets.frostchimera + 1
            elseif pr == 4 then
                petTargets.mythic = petTargets.mythic + 1
            end

            if isEqPet then
                equippedPetObj = { key = pkey, name = pname, rarity = pr, stars = pstars, shiny = pshiny, aid = pAid }
            end
            local gk = pkey .. "_" .. tostring(pstars) .. "_" .. (pshiny and "1" or "0")
            if not allPetsMap[gk] then
                allPetsMap[gk] = { id = pkey, name = pname, r = pr, st = pstars, sh = pshiny, cnt = 0, eq = false, aid = pAid }
            end
            allPetsMap[gk].cnt = allPetsMap[gk].cnt + 1
            if isEqPet then allPetsMap[gk].eq = true end

            if pr >= 4 then
                if not rarePetsMap[gk] then
                    rarePetsMap[gk] = { key = pkey, name = pname, rarity = pr, stars = pstars, shiny = pshiny, count = 0 }
                end
                rarePetsMap[gk].count = rarePetsMap[gk].count + 1
            end
        end
    end
    local allPetsArr = {}
    for _, v in pairs(allPetsMap) do table.insert(allPetsArr, v) end
    table.sort(allPetsArr, function(a, b)
        if a.r ~= b.r then return a.r > b.r end
        if a.eq ~= b.eq then return a.eq end
        if a.st ~= b.st then return a.st > b.st end
        return a.cnt > b.cnt
    end)
    if #allPetsArr > 60 then
        local trimmed = {}
        for i = 1, 60 do trimmed[i] = allPetsArr[i] end
        allPetsArr = trimmed
    end
    local rarePetsArr = {}
    for _, v in pairs(rarePetsMap) do table.insert(rarePetsArr, v) end
    table.sort(rarePetsArr, function(a, b)
        if a.rarity ~= b.rarity then return a.rarity > b.rarity end
        return a.stars > b.stars
    end)

    local wornGearIds = {}
    if type(data.worn) == "table" then
        for _, slots in pairs(data.worn) do
            if type(slots) == "table" then
                for _, gid in pairs(slots) do wornGearIds[tostring(gid)] = true end
            elseif slots then
                wornGearIds[tostring(slots)] = true
            end
        end
    end
    local gearCount = 0
    local secretGear = { scythe = 0, gun = 0, staff = 0, leash = 0, owl = 0, cannon = 0, total = 0 }
    local allGearMap = {}
    for gUid, g in pairs(type(data.gear) == "table" and data.gear or {}) do
        if type(g) == "table" then
            gearCount = gearCount + 1
            local sg = Farm.classifySecretGear(g)
            if sg then
                secretGear.total = secretGear.total + 1
                if sg == "scythe" then secretGear.scythe = secretGear.scythe + 1
                elseif sg == "gun" then secretGear.gun = secretGear.gun + 1
                elseif sg == "staff" then secretGear.staff = secretGear.staff + 1
                elseif sg == "leash" then secretGear.leash = secretGear.leash + 1
                elseif sg == "owl" then secretGear.owl = secretGear.owl + 1
                elseif sg == "cannon" then secretGear.cannon = secretGear.cannon + 1 end
            end
            local gkey = tostring(g.t or g.k or g.id or "")
            local gdef = nil
            if EquipMod then
                if type(EquipMod.Def) == "function" then
                    local okD, d = pcall(EquipMod.Def, gkey)
                    if okD and type(d) == "table" then gdef = d end
                elseif type(EquipMod.Defs) == "table" and type(EquipMod.Defs[gkey]) == "table" then
                    gdef = EquipMod.Defs[gkey]
                end
            end
            local gname = tostring((gdef and gdef.name) or g.name or gkey)
            local gr = tonumber(g.r) or (gdef and tonumber(gdef.r or gdef.rarity)) or 1
            if sg then gr = math.max(gr, 5) end
            local glv = tonumber(g.l or g.lv) or 0
            local gidStr = tostring(g.id or gUid)
            local isEqG = wornGearIds[gidStr] == true
            local gImgKey = (type(gdef) == "table" and (gdef.img or gdef.icon)) or gkey
            local gAid = extractAssetNum(gImgKey)
            if gAid == "" then gAid = extractAssetNum(gkey) end
            local ggk = gkey .. "_" .. tostring(gr) .. "_" .. tostring(glv) .. "_" .. (isEqG and "1" or "0")
            if not allGearMap[ggk] then
                allGearMap[ggk] = { id = gkey, name = gname, r = gr, lv = glv, cnt = 0, eq = isEqG, sg = sg or "", aid = gAid }
            end
            allGearMap[ggk].cnt = allGearMap[ggk].cnt + 1
        end
    end
    local allGearArr = {}
    for _, v in pairs(allGearMap) do table.insert(allGearArr, v) end
    table.sort(allGearArr, function(a, b)
        if a.r ~= b.r then return a.r > b.r end
        if a.eq ~= b.eq then return a.eq end
        if a.lv ~= b.lv then return a.lv > b.lv end
        return a.cnt > b.cnt
    end)
    if #allGearArr > 60 then
        local trimmed = {}
        for i = 1, 60 do trimmed[i] = allGearArr[i] end
        allGearArr = trimmed
    end

    local scrollsTbl = type(data.scrolls) == "table" and data.scrolls or {}
    local sScr = tonumber(scrollsTbl.s) or 0
    local mScr = tonumber(scrollsTbl.m) or 0
    local lScr = tonumber(scrollsTbl.l) or 0

    local payload = {
        game = "APL",
        licenseKey = tostring(wd.LicenseKey or getgenv().key or "DEFAULT"),
        machineName = tostring(wd.MachineName or "PC-01"),
        username = LocalPlayer.Name,
        displayName = LocalPlayer.DisplayName,
        userId = LocalPlayer.UserId,
        level = tonumber(data.level) or 1,
        gems = tonumber(data.gems) or 0,
        paidGems = tonumber(data.paidGems) or 0,
        ore = tonumber(data.ore) or 0,
        crestTokens = tonumber(data.crestTokens) or 0,
        bestWave = tonumber(data.best) or 0,
        teamPower = getTeamPower(data),
        currentPlace = tostring(currentActivity or "INFINITE FARM"),
        extra = {
            rolls = tonumber(data.rolls) or 0,
            ownedCount = ownedCnt,
            totalChars = totalCharsCount,
            scrolls = { s = sScr, m = mScr, l = lScr, total = sumTbl(data.scrolls) },
            frags = sumTbl(data.frags),
            petEggs = (PetsMod and PetsMod.Eggs and select(2, pcall(PetsMod.Eggs, data, "egg"))) or tonumber(data.petEggs) or 0,
            beastEggs = (PetsMod and PetsMod.Eggs and select(2, pcall(PetsMod.Eggs, data, "beast"))) or tonumber(data.beastEggs) or 0,
            winterEggs = math.max((PetsMod and PetsMod.Eggs and select(2, pcall(PetsMod.Eggs, data, "winter_egg"))) or 0, tonumber(data.winterEggs) or 0),
            frostShards = (type(data.pixelmas) == "table" and tonumber(data.pixelmas.shards)) or 0,
            elemKeys = (PetsMod and PetsMod.Eggs and select(2, pcall(PetsMod.Eggs, data, "ekey"))) or tonumber(data.elemKeys) or 0,
            lootBags = ((PetsMod and PetsMod.Eggs and select(2, pcall(PetsMod.Eggs, data, "wbbag"))) or tonumber(data.wbBags) or tonumber(data.lootBags) or 0)
                + ((PetsMod and PetsMod.Eggs and select(2, pcall(PetsMod.Eggs, data, "lootbag"))) or 0),
            petsCount = petsCount,
            tenTails = petTargets.tentails,
            petTargets = petTargets,
            gearCount = gearCount,
            secretGear = secretGear,
            targets = {
                soulking = targetCount("soulking"),
                maskking = targetCount("maskking"),
                contractqueen = targetCount("contractqueen"),
                scythemaster = targetCount("scythemaster"),
                moonfang = targetCount("moonfang"),
                herox = targetCount("herox"),
                lioness = targetCount("lioness"),
            },
            rarities = rarities,
            team = teamArr,
            pet = equippedPetObj,
            rarePets = rarePetsArr,
            tradeableUnits = tradeableUnits,
            chars = allCharsArr,
            petsList = allPetsArr,
            gearList = allGearArr,
            machineName = tostring(wd.MachineName or "PC-01"),
        },
    }

    local okEnc, jsonBody = pcall(HttpService.JSONEncode, HttpService, payload)
    if not okEnc or type(jsonBody) ~= "string" then return end

    local okReq, res = pcall(reqFn, {
        Url = url,
        Method = "POST",
        Headers = { ["Content-Type"] = "application/json" },
        Body = jsonBody,
    })
    if okReq and type(res) == "table" and (res.StatusCode == 200 or res.Success == true) then
        if not webSyncLoggedOk then
            webSyncLoggedOk = true
            addLog("Web Sync Connected!")
        end
    end
end

--// ====================================================================
--// 3.5 CROSS-SERVER AUTO TRADE ENGINE (SENDER + RECEIVER + BEACON)
--// ====================================================================
local doAutoTrade = (function()
local TeleportService = game:GetService("TeleportService")
local tradeState = {
    active = false,
    partner = "",
    youReady = false,
    themReady = false,
    state = nil,
    lastDoneAt = 0,
    lastBeaconAt = 0,
    lastTradeCheckAt = 0,
    lastTeleportAt = 0,
    busy = false,
    completedCount = 0,
    rejectedItems = {},
    failedJobIds = {},
    hopping = false,
}

local function isSenderAllowed(fromName)
    local at = cfg.AutoTrade
    if type(at) ~= "table" or type(at.AllowedSenders) ~= "table" or #at.AllowedSenders == 0 then
        return true
    end
    local low = string.lower(tostring(fromName or ""))
    for _, name in ipairs(at.AllowedSenders) do
        if string.lower(tostring(name or "")) == low then return true end
    end
    return false
end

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

local function initTradeEventListener()
    local tradeEv = Remotes and Remotes:FindFirstChild("TradeEv")
    local tradeFn = Remotes and Remotes:FindFirstChild("Trade")
    if not tradeEv or not tradeFn then return end

    tradeEv.OnClientEvent:Connect(function(evName, payload)
        local at = cfg.AutoTrade
        local isEnabled = type(at) == "table" and at.Enabled == true
        local role = string.lower(tostring((type(at) == "table" and at.Role) or "sender"))

        if evName == "request" and type(payload) == "table" then
            if isEnabled and role == "receiver" then
                if isSenderAllowed(payload.from) then
                    addLog("Trade accept: " .. tostring(payload.from))
                    task.spawn(function()
                        task.wait(0.25)
                        pcall(function() tradeFn:InvokeServer("yes", payload.fromId) end)
                    end)
                else
                    pcall(function() tradeFn:InvokeServer("no", payload.fromId) end)
                end
            end
            return
        end

        if evName == "open" or evName == "update" then
            if type(payload) == "table" then
                tradeState.active = true
                tradeState.partner = tostring(payload.partner or "")
                tradeState.youReady = payload.youReady == true
                tradeState.themReady = payload.themReady == true
                tradeState.state = payload

                if isEnabled and role == "receiver" and tradeState.themReady and not tradeState.youReady then
                    task.spawn(function()
                        task.wait(0.45)
                        if tradeState.active and tradeState.themReady and not tradeState.youReady then
                            addLog("Trade READY (Receiver)")
                            pcall(function() tradeFn:InvokeServer("ready", true) end)
                        end
                    end)
                end
            end
            return
        end

        if evName == "done" then
            local sentItems = tradeState.sentLabels
            local partner = tradeState.partnerName or (cfg.AutoTrade and cfg.AutoTrade.ReceiverName) or ""
            tradeState.sentLabels = nil
            tradeState.active = false
            tradeState.youReady = false
            tradeState.themReady = false
            tradeState.state = nil
            tradeState.lastDoneAt = os.clock()
            tradeState.completedCount = tradeState.completedCount + 1
            addLog("Trade DONE (#" .. tostring(tradeState.completedCount) .. ")!")
            if type(sentItems) == "table" and #sentItems > 0 then
                task.spawn(function()
                    local reqFn = getHttpRequestFn()
                    local logUrl = tostring((cfg.WebDashboard and cfg.WebDashboard.Url) or "")
                    if not reqFn or logUrl == "" then return end
                    local histUrl = logUrl:gsub("/api/log.*$", "/api/trade/history")
                    local lic = tostring((cfg.WebDashboard and cfg.WebDashboard.LicenseKey) or getgenv().key or "DEFAULT")
                    pcall(reqFn, {
                        Url = histUrl,
                        Method = "POST",
                        Headers = { ["Content-Type"] = "application/json" },
                        Body = HttpService:JSONEncode({
                            key = lic,
                            sender = LocalPlayer and LocalPlayer.Name or "Unknown",
                            receiver = tostring(partner),
                            items = sentItems,
                            ts = os.time(),
                        }),
                    })
                end)
            end
            task.delay(0.6, dismissTradeDonePopup)
            return
        end

        if evName == "closed" or evName == "declined" or evName == "failed" then
            tradeState.active = false
            tradeState.youReady = false
            tradeState.themReady = false
            tradeState.state = nil
            addLog("Trade " .. tostring(evName) .. ": " .. tostring((type(payload) == "table" and (payload.msg or payload.by)) or ""))
        end
    end)
end
pcall(initTradeEventListener)

local function sendReceiverBeacon()
    local at = cfg.AutoTrade
    if type(at) ~= "table" then return false end
    local url = tostring(at.BeaconUrl or ""):gsub("/+$", "")
    if url == "" then return false end
    local reqFn = getHttpRequestFn()
    if not reqFn then return false end
    local lic = tostring((cfg.WebDashboard and cfg.WebDashboard.LicenseKey) or getgenv().key or "DEFAULT")
    local okEnc, body = pcall(HttpService.JSONEncode, HttpService, {
        licenseKey = lic,
        username = LocalPlayer.Name,
        userId = LocalPlayer.UserId,
        placeId = game.PlaceId,
        jobId = game.JobId,
        players = #Players:GetPlayers(),
        maxPlayers = Players.MaxPlayers or 24,
        maxConcurrent = tonumber(at.MaxConcurrent) or 1,
    })
    if not okEnc then return false end
    local okReq, res = pcall(reqFn, {
        Url = url,
        Method = "POST",
        Headers = { ["Content-Type"] = "application/json" },
        Body = body,
    })
    return okReq and type(res) == "table" and (res.StatusCode == 200 or res.Success == true)
end

local function callTradeQueue(action, receiverName)
    local at = cfg.AutoTrade
    if type(at) ~= "table" then return nil end
    local qUrl = tostring(at.QueueUrl or ""):gsub("/+$", "")
    if qUrl == "" then
        local bUrl = tostring(at.BeaconUrl or ""):gsub("/+$", "")
        qUrl = bUrl:gsub("/beacon$", "/queue")
    end
    if qUrl == "" then return nil end
    local reqFn = getHttpRequestFn()
    if not reqFn then return nil end
    local okEnc, body = pcall(HttpService.JSONEncode, HttpService, {
        action = action,
        receiver = receiverName,
        sender = LocalPlayer.Name,
        maxConcurrent = tonumber(at.MaxConcurrent) or 1,
        ttlMs = 95000,
    })
    if not okEnc then return nil end
    local okReq, res = pcall(reqFn, {
        Url = qUrl,
        Method = "POST",
        Headers = { ["Content-Type"] = "application/json" },
        Body = body,
    })
    if not okReq or type(res) ~= "table" then return nil end
    local okDec, obj = pcall(HttpService.JSONDecode, HttpService, tostring(res.Body or res.body or ""))
    return okDec and type(obj) == "table" and obj or nil
end

local function queueScriptForTeleport(roleStr, receiverName)
    pcall(function()
        local qot = queue_on_teleport or (type(syn) == "table" and syn.queue_on_teleport) or (type(fluxus) == "table" and fluxus.queue_on_teleport)
        if typeof(qot) ~= "function" then return end
        local k = tostring((cfg.WebDashboard and cfg.WebDashboard.LicenseKey) or getgenv().key or "")
        local m = tostring((cfg.WebDashboard and cfg.WebDashboard.MachineName) or getgenv().machine or "PC-01")
        local at = cfg.AutoTrade or {}
        local loaderUrl = tostring(getgenv().LoaderUrl or at.LoaderUrl or "https://raw.githubusercontent.com/sleephub-dev/sleephub/main/apl.lua")
        local cfgJson = ""
        if type(getgenv().Config) == "table" then
            local okJ, enc = pcall(HttpService.JSONEncode, HttpService, getgenv().Config)
            if okJ and type(enc) == "string" and #enc < 8192 then cfgJson = enc end
        end
        if cfgJson ~= "" then
            qot(string.format(
                'getgenv().key=%q;getgenv().machine=%q;local okC,c=pcall(game:GetService("HttpService").JSONDecode,game:GetService("HttpService"),%q);if okC and type(c)=="table" then getgenv().Config=c end;loadstring(game:HttpGet(%q))()',
                k, m, cfgJson, loaderUrl
            ))
        else
            local modeVal = tostring((type(getgenv().Config) == "table" and getgenv().Config.Mode) or "All")
            qot(string.format(
                'getgenv().key=%q;getgenv().machine=%q;getgenv().Config=getgenv().Config or {};getgenv().Config.Mode=%q;getgenv().APL_Config=getgenv().APL_Config or {};getgenv().APL_Config.AutoTrade={Enabled=true,Role=%q,ReceiverName=%q,AutoTeleport=true,HopAfterTrade=%s,AutoFindLowServer=%s,MaxConcurrent=%d,LoaderUrl=%q};loadstring(game:HttpGet(%q))()',
                k, m, modeVal, tostring(roleStr), tostring(receiverName or ""),
                tostring(at.HopAfterTrade ~= false),
                tostring(at.AutoFindLowServer ~= false),
                tonumber(at.MaxConcurrent) or 1,
                loaderUrl,
                loaderUrl
            ))
        end
    end)
end

local function fetchPublicServersList()
    local reqFn = getHttpRequestFn()
    if not reqFn then return {} end
    local list = {}
    -- 1. Try cached Cloudflare Worker /api/servers first (zero 429 even with 100+ bots!)
    local baseUrl = tostring((cfg.WebDashboard and cfg.WebDashboard.Url) or (cfg.AutoTrade and cfg.AutoTrade.BeaconUrl) or "")
    local apiServers = baseUrl ~= "" and baseUrl:gsub("/api/.*$", "/api/servers?placeId=" .. tostring(game.PlaceId)) or ""
    if apiServers ~= "" then
        local okW, resW = pcall(reqFn, { Url = apiServers, Method = "GET" })
        if okW and type(resW) == "table" then
            local okJ, objW = pcall(HttpService.JSONDecode, HttpService, tostring(resW.Body or resW.body or ""))
            if okJ and type(objW) == "table" and type(objW.servers) == "table" and #objW.servers > 0 then
                return objW.servers
            end
        end
    end
    -- 2. Fallback: direct Roblox Public Servers API
    local url = "https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Asc&limit=100"
    local okReq, res = pcall(reqFn, { Url = url, Method = "GET" })
    if okReq and type(res) == "table" then
        local okDec, obj = pcall(HttpService.JSONDecode, HttpService, tostring(res.Body or res.body or ""))
        if okDec and type(obj) == "table" and type(obj.data) == "table" then
            return obj.data
        end
    end
    return list
end

local function hopToOtherServer(excludeJobId, roleStr, receiverName)
    if tradeState.hopping then return false end
    tradeState.hopping = true
    getgenv().__SLEEP_HOPPING = true
    local now = os.clock()
    for jid, exp in pairs(tradeState.failedJobIds) do
        if exp <= now then tradeState.failedJobIds[jid] = nil end
    end

    local servers = fetchPublicServersList()
    local primaryPool, fallbackPool = {}, {}
    for _, srv in ipairs(servers) do
        if type(srv) == "table" and srv.id then
            local sid = tostring(srv.id)
            if sid ~= game.JobId and sid ~= tostring(excludeJobId or "") and not tradeState.failedJobIds[sid] then
                local playing = tonumber(srv.playing) or 99
                local maxP = tonumber(srv.maxPlayers) or 24
                if playing >= 2 and playing <= math.max(2, maxP - 5) then
                    table.insert(primaryPool, sid)
                elseif playing >= 1 and playing <= math.max(1, maxP - 2) then
                    table.insert(fallbackPool, sid)
                end
            end
        end
    end

    local pool = (#primaryPool > 0) and primaryPool or fallbackPool
    if #pool == 0 then
        tradeState.hopping = false
        getgenv().__SLEEP_HOPPING = false
        return false
    end

    -- Shuffle pool so multiple bots don't collide on the same server
    for i = #pool, 2, -1 do
        local j = math.random(1, i)
        pool[i], pool[j] = pool[j], pool[i]
    end

    queueScriptForTeleport(roleStr, receiverName)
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
            local waitStart = os.clock()
            while not failedThis and (os.clock() - waitStart) < 4.5 do
                task.wait(0.25)
            end
        end
        if conn then pcall(function() conn:Disconnect() end) end
        if not failedThis then
            tradeState.hopping = false
            getgenv().__SLEEP_HOPPING = false
            return true
        end
        tradeState.failedJobIds[targetId] = os.clock() + 300
        task.wait(0.8)
    end
    tradeState.hopping = false
    getgenv().__SLEEP_HOPPING = false
    return false
end

local function fetchReceiverBeacon(receiverName)
    local at = cfg.AutoTrade
    if type(at) ~= "table" then return nil end
    local url = tostring(at.BeaconUrl or ""):gsub("/+$", "")
    if url == "" then return nil end
    local reqFn = getHttpRequestFn()
    if not reqFn then return nil end
    local lic = tostring((cfg.WebDashboard and cfg.WebDashboard.LicenseKey) or getgenv().key or "DEFAULT")
    local function qEnc(s)
        return tostring(s or ""):gsub("([^%w%-_%.~])", function(c) return string.format("%%%02X", string.byte(c)) end)
    end
    local fullUrl = url .. "?key=" .. qEnc(lic) .. "&receiver=" .. qEnc(receiverName)
    local okReq, res = pcall(reqFn, { Url = fullUrl, Method = "GET" })
    if not okReq or type(res) ~= "table" then return nil end
    local okDec, obj = pcall(HttpService.JSONDecode, HttpService, tostring(res.Body or res.body or ""))
    if okDec and type(obj) == "table" and obj.found and obj.online and obj.jobId and obj.jobId ~= "" then
        return obj
    end
    return nil
end

local function collectTradeOfferQueue(data)
    local at = cfg.AutoTrade
    local itCfg = (type(at) == "table" and type(at.Items) == "table") and at.Items or {}
    local queue = {}
    local counts = { secretUnits = 0, beastEggs = 0, winterEggs = 0, elemKeys = 0, petEggs = 0, secretGear = 0, rarePets = 0 }
    local nowClk = os.clock()

    local function isRejected(sig)
        local exp = tradeState.rejectedItems[sig]
        if exp and exp > nowClk then return true end
        if exp then tradeState.rejectedItems[sig] = nil end
        return false
    end

    local inTeam = {}
    if type(data.team) == "table" then
        for _, cid in pairs(data.team) do
            if type(cid) == "string" and cid ~= "" then inTeam[cid] = true end
        end
    end

    local TradeItemsMod = optRequire(Shared and Shared:FindFirstChild("TradeItems"))
    local function isStackBlockedByGame(sk)
        if TradeItemsMod and type(TradeItemsMod.IsStackBlocked) == "function" then
            local okB, blk = pcall(TradeItemsMod.IsStackBlocked, sk)
            if okB and blk == true then return true end
        end
        return false
    end

    local function eggCount(k)
        local n = 0
        if PetsMod and type(PetsMod.Eggs) == "function" then
            local okE, v = gameCall(PetsMod.Eggs, data, k)
            if okE and tonumber(v) then n = tonumber(v) end
        end
        local direct = tonumber(data[k]) or 0
        if direct > n then n = direct end
        return n
    end

    -- 1A. Secret/Divine Fighter Stacks (sc_*) — สแกนอัตโนมัติจาก Pets.Stacks & Pets.SecretStacks (รองรับจูโซ, คาเนกิ และตัวใหม่ทุกตัว!)
    if itCfg.SecretUnits ~= false then
        local seenStacks = {}
        local secretStackKeys = {}
        local function addStackKey(sk, lbl, isBound)
            if type(sk) ~= "string" or sk == "" or seenStacks[sk] or isBound then return end
            seenStacks[sk] = true
            table.insert(secretStackKeys, { key = sk, label = lbl or sk })
        end
        if PetsMod and type(PetsMod.Stacks) == "table" then
            for _, entry in ipairs(PetsMod.Stacks) do
                if type(entry) == "table" and type(entry.key) == "string" then
                    if entry.char ~= nil or entry.key:sub(1, 3) == "sc_" then
                        addStackKey(entry.key, entry.name or entry.key, entry.bound == true)
                    end
                end
            end
        end
        if PetsMod and type(PetsMod.SecretStacks) == "table" then
            for _, entry in pairs(PetsMod.SecretStacks) do
                if type(entry) == "table" and type(entry.key) == "string" then
                    addStackKey(entry.key, entry.name or entry.key, entry.bound == true)
                end
            end
        end
        for _, sk in ipairs({ "sc_soulking", "sc_maskking", "sc_contractqueen", "sc_scythemaster", "sc_moonfang", "sc_herox", "sc_lioness", "sc_despair" }) do
            addStackKey(sk, sk, false)
        end
        for _, item in ipairs(secretStackKeys) do
            local sk = item.key
            local sig = "egg:" .. sk
            local n = eggCount(sk)
            if n > 0 and not isRejected(sig) and not isStackBlockedByGame(sk) then
                counts.secretUnits = counts.secretUnits + n
                table.insert(queue, { kind = "egg", key = sk, amount = n, label = item.label, sig = sig })
            end
        end
    end

    -- 2. Eggs / Keys / Bags / Mythic Tokens
    local stackChecks = {
        { flag = itCfg.BeastEggs ~= false,   key = "beast",      stat = "beastEggs" },
        { flag = itCfg.WinterEggs ~= false and (data.paidOk == nil or data.paidOk == true), key = "winter_egg", stat = "winterEggs" },
        { flag = itCfg.ElemKeys ~= false,    key = "ekey",       stat = "elemKeys" },
        { flag = itCfg.PetEggs == true,      key = "egg",        stat = "petEggs" },
        { flag = itCfg.LootBags == true,     key = "wbbag",      stat = nil },
        { flag = itCfg.LootBags == true,     key = "lootbag",    stat = nil },
        { flag = itCfg.MythicTokens == true, key = "mtoken",     stat = nil },
    }
    for _, sc in ipairs(stackChecks) do
        local sig = "egg:" .. sc.key
        if sc.flag and not isRejected(sig) and not isStackBlockedByGame(sc.key) then
            local n = eggCount(sc.key)
            if sc.key == "winter_egg" then n = math.max(n, tonumber(data.winterEggs) or 0) end
            if n > 0 then
                if sc.stat then counts[sc.stat] = counts[sc.stat] + n end
                table.insert(queue, { kind = "egg", key = sc.key, amount = n, label = sc.key, sig = sig })
            end
        end
    end

    -- 3. Unworn & Unlocked Secret / Mythic Gear
    if itCfg.SecretGear ~= false or itCfg.MythicGear == true then
        for gid, g in pairs(type(data.gear) == "table" and data.gear or {}) do
            local sig = "gear:" .. tostring(gid)
            if type(g) == "table" and not g.lock and not g.locked and not isRejected(sig) then
                local okW, worn = gameCall(Meta.Wearer, data, gid)
                local okT, canTrade = gameCall(Meta.GearTradeable, g)
                local smithBusy = type(data.smithPending) == "table" and data.smithPending.id == gid
                if not worn and not smithBusy and canTrade then
                    local sg = Farm.classifySecretGear(g)
                    local gr = tonumber(g.r) or 1
                    if (sg and itCfg.SecretGear ~= false) or (gr >= 4 and itCfg.MythicGear == true) then
                        if sg then counts.secretGear = counts.secretGear + 1 end
                        table.insert(queue, { kind = "gear", id = gid, label = tostring(g.t or g.k or gid), sig = sig })
                    end
                end
            end
        end
    end

    -- 4. Unequipped & Unlocked Rare Pets (Secret / Divine / Mythic)
    if itCfg.RarePets ~= false then
        local minR = tonumber(itCfg.MinPetRarity) or 5
        for pid, p in pairs(type(data.petBag) == "table" and data.petBag or {}) do
            local sig = "pet:" .. tostring(pid)
            if type(p) == "table" and pid ~= data.petId and p.id ~= data.petId and not p.lock and not p.locked and not isRejected(sig) then
                local pkey = tostring(p.k or p.t or "")
                local okD, pdef = gameCall(PetsMod.Def, pkey)
                local pr = (okD and type(pdef) == "table" and tonumber(pdef.rarity)) or 1
                local petOk = true
                if PetsMod and type(PetsMod.Tradeable) == "function" then
                    local okPT, ptRes = gameCall(PetsMod.Tradeable, p)
                    if okPT and ptRes == false then petOk = false end
                end
                if pr >= minR and petOk then
                    counts.rarePets = counts.rarePets + 1
                    table.insert(queue, { kind = "pet", id = pid, label = tostring((pdef and pdef.name) or pkey), sig = sig })
                end
            end
        end
    end

    return queue, counts
end

local function shouldTriggerTradeWarp(queue, counts, inReceiverServer)
    if #queue == 0 then return false end
    if inReceiverServer then return true end
    local trig = (type(cfg.AutoTrade) == "table" and type(cfg.AutoTrade.MinTrigger) == "table") and cfg.AutoTrade.MinTrigger or {}
    if trig.AnySecretUnit ~= false and counts.secretUnits > 0 then return true end
    if trig.AnySecretGear ~= false and counts.secretGear > 0 then return true end
    if trig.AnyRarePet ~= false and counts.rarePets > 0 then return true end
    if (tonumber(trig.BeastEggs) or 0) > 0 and counts.beastEggs >= tonumber(trig.BeastEggs) then return true end
    if (tonumber(trig.WinterEggs) or 0) > 0 and counts.winterEggs >= tonumber(trig.WinterEggs) then return true end
    if (tonumber(trig.ElemKeys) or 0) > 0 and counts.elemKeys >= tonumber(trig.ElemKeys) then return true end
    if (tonumber(trig.PetEggs) or 0) > 0 and counts.petEggs >= tonumber(trig.PetEggs) then return true end
    return false
end

local function findPlayerByNameCI(targetName)
    local low = string.lower(tostring(targetName or ""))
    if low == "" then return nil end
    for _, p in ipairs(Players:GetPlayers()) do
        if string.lower(p.Name) == low or string.lower(p.DisplayName) == low then
            return p
        end
    end
    return nil
end

local function doAutoTrade(data)
    local at = cfg.AutoTrade
    if type(at) ~= "table" or at.Enabled ~= true then return false end

    local role = string.lower(tostring(at.Role or "sender"))
    local checkInt = math.max(5, tonumber(at.CheckInterval) or 20)

    -- RECEIVER MODE: Broadcast server JobId beacon, auto-hop if room almost full, wait for trades
    if role == "receiver" then
        currentActivity = tradeState.active and ("TRADING: " .. tradeState.partner) or "AUTO TRADE RECEIVER"
        if tradeState.lastBeaconAt == 0 or (os.clock() - tradeState.lastBeaconAt >= 25) then
            tradeState.lastBeaconAt = os.clock()
            task.spawn(sendReceiverBeacon)
        end
        if at.AutoFindLowServer ~= false and not tradeState.active and (os.clock() - tradeState.lastTeleportAt >= 60) then
            local pNow = #Players:GetPlayers()
            local pMax = Players.MaxPlayers or 24
            if pNow >= math.max(10, pMax - 3) then
                tradeState.lastTeleportAt = os.clock()
                addLog("Server full (" .. tostring(pNow) .. "/" .. tostring(pMax) .. ") -> hopping to low-pop...")
                task.spawn(hopToOtherServer, game.JobId, "Receiver", "")
            end
        end
        return true -- pause dungeon modes so receiver stays ready for trades
    end

    -- SENDER MODE
    local receiverName = tostring(at.ReceiverName or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if receiverName == "" or string.lower(receiverName) == string.lower(LocalPlayer.Name) then
        return false
    end
    if tradeState.busy or tradeState.active then
        currentActivity = "TRADING -> " .. receiverName
        return true
    end
    if tradeState.lastTradeCheckAt ~= 0 and (os.clock() - tradeState.lastTradeCheckAt < checkInt) then
        return false
    end
    tradeState.lastTradeCheckAt = os.clock()

    local targetPlr = findPlayerByNameCI(receiverName)
    local queue, counts = collectTradeOfferQueue(data)
    if not shouldTriggerTradeWarp(queue, counts, targetPlr ~= nil) then
        -- ส่งของหมดแล้วและยังอยู่ในห้องตัวรับ -> ปล่อยคิว + วาร์ปออกคืนที่ให้จออื่น!
        if targetPlr and #queue == 0 and (tradeState.completedCount > 0 or at.HopAfterTrade ~= false) then
            task.spawn(callTradeQueue, "release", receiverName)
            if at.HopAfterTrade ~= false and (os.clock() - tradeState.lastTeleportAt >= 25) then
                tradeState.lastTeleportAt = os.clock()
                addLog("All items traded -> hopping out to free slot...")
                task.spawn(hopToOtherServer, game.JobId, "Sender", receiverName)
            end
        end
        return false
    end

    -- Case A: Receiver is in a DIFFERENT server -> Claim Queue Slot first, then Cross-Server Teleport!
    if not targetPlr then
        if at.AutoTeleport ~= false and (os.clock() - tradeState.lastTeleportAt >= 25) then
            local qRes = callTradeQueue("claim", receiverName)
            if qRes and qRes.online == false then
                return false
            end
            if qRes and qRes.granted == false then
                local holder = (type(qRes.activeSenders) == "table" and qRes.activeSenders[1]) or "another bot"
                addLog("Trade queue busy (" .. tostring(holder) .. ") -> keep farming...")
                return false
            end
            local beacon = (qRes and type(qRes.beacon) == "table" and qRes.beacon) or fetchReceiverBeacon(receiverName)
            if beacon and beacon.jobId and beacon.jobId ~= game.JobId and (tonumber(beacon.placeId) or 0) > 0 then
                tradeState.lastTeleportAt = os.clock()
                currentActivity = "WARPING TO " .. receiverName
                addLog("Queue granted! Warping to " .. receiverName .. "...")
                queueScriptForTeleport("Sender", receiverName)
                pcall(function()
                    TeleportService:TeleportToPlaceInstance(tonumber(beacon.placeId), tostring(beacon.jobId), LocalPlayer)
                end)
                return true
            end
        end
        return false
    end

    -- Case B: Receiver is in THIS server -> Refresh Queue Lock & Execute Full Automated Trade!
    local tradeFn = Remotes and Remotes:FindFirstChild("Trade")
    if not tradeFn then return false end
    tradeState.busy = true
    currentActivity = "TRADING -> " .. targetPlr.Name

    task.spawn(function()
        local okRun, errRun = pcall(function()
            -- Refresh queue slot (or wait briefly if someone else is mid-trade in same room)
            local qCheck = callTradeQueue("claim", receiverName)
            if qCheck and qCheck.granted == false then
                addLog("Waiting turn in receiver room...")
                task.wait(4)
                return
            end

            local maxSlots = math.max(1, math.min(12, tonumber(at.MaxSlotsPerRun) or 8))
            addLog("Asking " .. targetPlr.Name .. " to trade (" .. tostring(#queue) .. " items)...")
            local askRes = tradeFn:InvokeServer("ask", targetPlr.UserId)
            if type(askRes) == "table" and askRes.ok == false then
                addLog("Trade ask failed: " .. tostring(askRes.msg or "?"))
                return
            end

            -- Wait for receiver to accept (up to 15s)
            local t0 = os.clock()
            while not tradeState.active and (os.clock() - t0) < 15 do
                task.wait(0.2)
            end
            if not tradeState.active then
                addLog("Trade open timeout")
                return
            end

            -- Add items up to maxSlots
            local added = 0
            for _, item in ipairs(queue) do
                if not tradeState.active or added >= maxSlots then break end
                local addRes = nil
                if item.kind == "egg" then
                    addRes = tradeFn:InvokeServer("add", "egg", item.key, item.amount)
                elseif item.kind == "char" then
                    addRes = tradeFn:InvokeServer("add", "char", item.id)
                elseif item.kind == "gear" then
                    addRes = tradeFn:InvokeServer("add", "gear", item.id)
                elseif item.kind == "pet" then
                    addRes = tradeFn:InvokeServer("add", "pet", item.id)
                end
                if type(addRes) == "table" and addRes.ok == false then
                    local errMsg = tostring(addRes.msg or "")
                    addLog("Skip " .. tostring(item.label) .. ": " .. errMsg)
                    if string.find(string.lower(errMsg), "full", 1, true) then
                        break
                    elseif item.sig then
                        -- Blacklist un-tradeable item for 30 mins so we NEVER spam empty trades!
                        tradeState.rejectedItems[item.sig] = os.clock() + 1800
                    end
                else
                    added = added + 1
                    tradeState.sentLabels = tradeState.sentLabels or {}
                    table.insert(tradeState.sentLabels, tostring(item.label or item.key or item.id))
                end
                task.wait(0.25)
            end

            if added == 0 then
                pcall(function() tradeFn:InvokeServer("cancel") end)
                callTradeQueue("release", receiverName)
                addLog("No tradeable items accepted -> released queue!")
                tradeState.lastTradeCheckAt = os.clock()
                local fresh0 = getPlayerData()
                local rem0 = fresh0 and collectTradeOfferQueue(fresh0) or {}
                if #rem0 == 0 and at.HopAfterTrade ~= false and (os.clock() - tradeState.lastTeleportAt >= 8) then
                    tradeState.lastTeleportAt = os.clock()
                    addLog("Hopping out of receiver room...")
                    hopToOtherServer(game.JobId, "Sender", receiverName)
                end
                return
            end

            -- Press READY
            task.wait(0.3)
            if tradeState.active then
                addLog("Offer ready (" .. tostring(added) .. " slots)...")
                tradeFn:InvokeServer("ready", true)
            end

            -- Wait for trade completion (countdown + server transfer, up to 25s)
            local t1 = os.clock()
            while tradeState.active and (os.clock() - t1) < 25 do
                task.wait(0.3)
            end
            if tradeState.active then
                pcall(function() tradeFn:InvokeServer("cancel") end)
                addLog("Trade finish timeout -> cancelled")
            end

            -- Check if any tradeable items remain; if done, release queue & hop out!
            task.wait(1.0)
            local freshData = getPlayerData()
            local remQueue = freshData and collectTradeOfferQueue(freshData) or {}
            if #remQueue == 0 then
                callTradeQueue("release", receiverName)
                addLog("Trade finished & queue released!")
                if at.HopAfterTrade ~= false and (os.clock() - tradeState.lastTeleportAt >= 8) then
                    tradeState.lastTeleportAt = os.clock()
                    addLog("Hopping back to farm server...")
                    hopToOtherServer(game.JobId, "Sender", receiverName)
                end
            end
        end)
        if not okRun then
            addLog("Trade err: " .. tostring(errRun):sub(1, 50))
        end
        tradeState.busy = false
        tradeState.lastTradeCheckAt = os.clock() - checkInt + 5
    end)

    return true
end
return doAutoTrade
end)()

--// ====================================================================
--// 4. MAIN AUTOMATION LOOP
--// ====================================================================
task.spawn(function()
    task.wait(2)
    addLog("SLEEP HUB [" .. tostring(cfg.ModeName or "ALL-IN-ONE") .. "] EXP: " .. tostring(licenseState.expiryText or "Lifetime"))

    local lastCodeCheck = 0
    local lastWebSync = 0
    while licenseState.valid do
        pcall(function()
            skipTutorialAndUI()

            local data = getPlayerData()
            if data then
                if os.clock() - lastCodeCheck >= 60 or lastCodeCheck == 0 then
                    lastCodeCheck = os.clock()
                    task.spawn(Farm.doRedeemCodes, data)
                end
                local tradingHold = doAutoTrade(data)
                if not tradingHold then
                    Farm.doClaimRewards(data)
                    Farm.doSummon(data)
                    Farm.doBestTeam(data)
                    Farm.doUpgradeHeroes(data)
                    Farm.doPets(data)
                    Farm.doGear(data)
                    Farm.doGuild(data)
                    Farm.doBond(data)
                    Farm.doRamen(data)
                    Farm.doTavern(data)
                    Farm.doCrest(data)
                    doModes(data)
                end

                local syncInterval = (type(cfg.WebDashboard) == "table" and tonumber(cfg.WebDashboard.Interval)) or 20
                if syncInterval < 5 then syncInterval = 5 end
                if lastWebSync == 0 or (os.clock() - lastWebSync >= syncInterval) then
                    lastWebSync = os.clock()
                    task.spawn(sendWebTelemetry, data)
                end
            end
        end)
        task.wait(cfg.LoopDelay or 1.2)
    end
end)

--// ====================================================================
--// 5. SLEEP HUB LIGHTWEIGHT PIXEL GLASS DASHBOARD (ZERO LAG)
--// ====================================================================
task.spawn(function()
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
for _, name in ipairs({ "KaiTanDashboard", "XSHubDashboard", "SleepHubDashboard" }) do
    if PlayerGui:FindFirstChild(name) then PlayerGui[name]:Destroy() end
end
if Lighting:FindFirstChild("XSHubBlur") then Lighting.XSHubBlur:Destroy() end

local THEME = {
    Backdrop     = Color3.fromRGB(8, 5, 9),
    CardBg       = Color3.fromRGB(16, 12, 18),
    SubCardBg    = Color3.fromRGB(22, 16, 24),
    SilBoxBg     = Color3.fromRGB(48, 22, 34),
    Border       = Color3.fromRGB(125, 38, 62),
    BorderSoft   = Color3.fromRGB(95, 50, 66),
    Accent       = Color3.fromRGB(242, 32, 82),
    AccentBright = Color3.fromRGB(255, 78, 120),
    AccentDim    = Color3.fromRGB(130, 18, 48),
    White        = Color3.fromRGB(255, 255, 255),
    TextMain     = Color3.fromRGB(245, 242, 246),
    TextMuted    = Color3.fromRGB(172, 154, 164),
    Positive     = Color3.fromRGB(100, 235, 155),
}
local GREEN_DOT = Color3.fromRGB(50, 235, 115)
local PIXEL_FONT = Enum.Font.Arcade

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SleepHubDashboard"
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local Backdrop = Instance.new("Frame")
Backdrop.Size = UDim2.fromScale(1, 1)
Backdrop.BackgroundColor3 = THEME.Backdrop
Backdrop.BackgroundTransparency = 0.34
Backdrop.BorderSizePixel = 0
Backdrop.Visible = true
Backdrop.Parent = ScreenGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 910, 0, 578)
Main.Position = UDim2.fromScale(0.5, 0.5)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.BackgroundTransparency = 1
Main.BorderSizePixel = 0
Main.Parent = Backdrop

local function makeCard(parent, size, pos, bgCol, strokeCol, bgTrans, strokeTrans)
    local f = Instance.new("Frame")
    f.Size = size
    f.Position = pos
    f.BackgroundColor3 = bgCol or THEME.CardBg
    f.BackgroundTransparency = bgTrans ~= nil and bgTrans or 0.32
    f.BorderSizePixel = 0
    f.Parent = parent
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 11)
    local st = Instance.new("UIStroke", f)
    st.Color = strokeCol or THEME.BorderSoft
    st.Transparency = strokeTrans ~= nil and strokeTrans or 0.48
    st.Thickness = 1
    return f, st
end

local function makeLabel(parent, text, size, pos, fontSize, col, align)
    local l = Instance.new("TextLabel")
    l.Size = size
    l.Position = pos
    l.BackgroundTransparency = 1
    l.Text = text
    l.Font = PIXEL_FONT
    l.TextSize = fontSize or 12
    l.TextColor3 = col or THEME.TextMain
    l.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    l.TextStrokeTransparency = 0.45
    l.TextXAlignment = align or Enum.TextXAlignment.Left
    l.TextTruncate = Enum.TextTruncate.AtEnd
    l.Parent = parent
    return l
end

local function makeUIIcon(parent, iconName, size, pos)
    local img = Instance.new("ImageLabel")
    img.Size = size
    img.Position = pos
    img.BackgroundTransparency = 1
    img.ScaleType = Enum.ScaleType.Fit
    pcall(function() img.ResampleMode = Enum.ResamplerMode.Pixelated end)
    pcall(function()
        local off, sz, key = Assets.UIIcon(iconName)
        img.Image = Assets.Id(key)
        img.ImageRectOffset = off
        img.ImageRectSize = sz
    end)
    img.Parent = parent
    return img
end

local function setCharSprite(imgLabel, charId, isSilhouette, isEvo)
    pcall(function()
        local key = charId
        if Defs.Form then
            local okForm, form = pcall(Defs.Form, charId, isEvo == true)
            if okForm and type(form) == "table" and form.img then key = form.img end
        end
        imgLabel.Image = Assets.Id(key)
        imgLabel.ScaleType = Enum.ScaleType.Fit
        pcall(function() imgLabel.ResampleMode = Enum.ResamplerMode.Pixelated end)
        local zoom = Assets.SpriteZoom and Assets.SpriteZoom[key]
        if zoom then
            imgLabel.ImageRectOffset = Vector2.new(zoom[1], zoom[2])
            imgLabel.ImageRectSize = Vector2.new(zoom[3], zoom[4])
        else
            imgLabel.ImageRectOffset = Vector2.new(0, 0)
            imgLabel.ImageRectSize = Vector2.new(0, 0)
        end
        imgLabel.ImageColor3 = isSilhouette and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(255, 255, 255)
    end)
end

-- Top Bar: Frameless Logo + SLEEP HUB
if LOGO_ASSET ~= "" then
    local LogoImg = Instance.new("ImageLabel")
    LogoImg.Size = UDim2.fromOffset(58, 58)
    LogoImg.Position = UDim2.fromOffset(18, 4)
    LogoImg.BackgroundTransparency = 1
    LogoImg.ScaleType = Enum.ScaleType.Fit
    LogoImg.Image = LOGO_ASSET
    LogoImg.ZIndex = 3
    LogoImg.Parent = Main
else
    makeLabel(Main, "XS", UDim2.fromOffset(54, 48), UDim2.fromOffset(20, 8), 22, THEME.AccentBright, Enum.TextXAlignment.Center)
end
makeLabel(Main, "SLEEP HUB", UDim2.fromOffset(290, 26), UDim2.fromOffset(84, 12), 19, THEME.White)
makeLabel(Main, "ANIME PIXEL LEGENDS - LIVE", UDim2.fromOffset(290, 14), UDim2.fromOffset(84, 41), 9, THEME.AccentBright)

-- Player Card
local PlayerCard = makeCard(Main, UDim2.fromOffset(298, 50), UDim2.fromOffset(502, 8), THEME.CardBg, THEME.BorderSoft, 0.28, 0.35)
local AvatarImg = Instance.new("ImageLabel")
AvatarImg.Size = UDim2.fromOffset(36, 36)
AvatarImg.Position = UDim2.fromOffset(8, 7)
AvatarImg.BackgroundColor3 = THEME.SubCardBg
AvatarImg.BackgroundTransparency = 0.3
AvatarImg.Parent = PlayerCard
Instance.new("UICorner", AvatarImg).CornerRadius = UDim.new(1, 0)
local avStroke = Instance.new("UIStroke", AvatarImg)
avStroke.Color = THEME.BorderSoft
avStroke.Transparency = 0.5
avStroke.Thickness = 1
task.spawn(function()
    pcall(function()
        AvatarImg.Image = Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
    end)
end)
makeLabel(PlayerCard, LocalPlayer and LocalPlayer.Name or "Player", UDim2.fromOffset(238, 18), UDim2.fromOffset(52, 9), 11, THEME.White)
local PlayerSub = makeLabel(PlayerCard, "00:00:00 | 60 FPS | 0ms", UDim2.fromOffset(238, 14), UDim2.fromOffset(52, 29), 9, THEME.TextMuted)

-- Compact MacBook Traffic-Light Buttons (Green = 3D | Yellow = Minimize | Red = Close)
local Controls = makeCard(Main, UDim2.fromOffset(74, 28), UDim2.new(1, -94, 0, 19), THEME.CardBg, THEME.BorderSoft, 0.28, 0.35)
Instance.new("UICorner", Controls).CornerRadius = UDim.new(1, 0)
Controls.ZIndex = 20

local function makeMacBtn(xPos, baseCol, hoverCol)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(12, 12)
    b.Position = UDim2.fromOffset(xPos, 8)
    b.BackgroundColor3 = baseCol
    b.Text = ""
    b.AutoButtonColor = false
    b.ZIndex = 22
    b.Parent = Controls
    Instance.new("UICorner", b).CornerRadius = UDim.new(1, 0)
    local glow = Instance.new("UIStroke", b)
    glow.Color = baseCol
    glow.Thickness = 1.5
    glow.Transparency = 0.7
    b.MouseEnter:Connect(function() b.BackgroundColor3 = hoverCol end)
    b.MouseLeave:Connect(function() b.BackgroundColor3 = baseCol end)
    return b, glow
end

local BtnHide3D, st3D = makeMacBtn(12, Color3.fromRGB(40, 200, 64), Color3.fromRGB(72, 232, 96))
local BtnMin = makeMacBtn(31, Color3.fromRGB(254, 188, 46), Color3.fromRGB(255, 212, 88))
local BtnClose = makeMacBtn(50, Color3.fromRGB(255, 95, 87), Color3.fromRGB(255, 125, 118))

-- Sleek Draggable Restore Pill with XS Logo + Green Live Dot (ไม่ทับปุ่มเพชรเกม!)
local MinRestoreBtn = Instance.new("TextButton")
MinRestoreBtn.Size = UDim2.fromOffset(138, 38)
MinRestoreBtn.Position = UDim2.new(1, -154, 0, 64)
MinRestoreBtn.BackgroundColor3 = Color3.fromRGB(16, 12, 18)
MinRestoreBtn.BackgroundTransparency = 0.16
MinRestoreBtn.Text = ""
MinRestoreBtn.AutoButtonColor = false
MinRestoreBtn.Visible = false
MinRestoreBtn.ZIndex = 30
MinRestoreBtn.Parent = ScreenGui
Instance.new("UICorner", MinRestoreBtn).CornerRadius = UDim.new(0, 10)
local minStroke = Instance.new("UIStroke", MinRestoreBtn)
minStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
minStroke.Color = THEME.Accent
minStroke.Transparency = 0.28
minStroke.Thickness = 1.4

if LOGO_ASSET ~= "" then
    local mLogo = Instance.new("ImageLabel")
    mLogo.Size = UDim2.fromOffset(26, 26)
    mLogo.Position = UDim2.fromOffset(8, 6)
    mLogo.BackgroundTransparency = 1
    mLogo.ScaleType = Enum.ScaleType.Fit
    mLogo.Image = LOGO_ASSET
    mLogo.ZIndex = 31
    mLogo.Parent = MinRestoreBtn
end
local mLbl = makeLabel(MinRestoreBtn, "SLEEP HUB", UDim2.fromOffset(84, 38), UDim2.fromOffset(38, 0), 9, THEME.White, Enum.TextXAlignment.Left)
mLbl.ZIndex = 31
local mDot = Instance.new("Frame")
mDot.Size = UDim2.fromOffset(6, 6)
mDot.Position = UDim2.new(1, -12, 0.5, 0)
mDot.AnchorPoint = Vector2.new(0.5, 0.5)
mDot.BackgroundColor3 = GREEN_DOT
mDot.BorderSizePixel = 0
mDot.ZIndex = 31
mDot.Parent = MinRestoreBtn
Instance.new("UICorner", mDot).CornerRadius = UDim.new(1, 0)

MinRestoreBtn.MouseEnter:Connect(function()
    MinRestoreBtn.BackgroundColor3 = Color3.fromRGB(38, 16, 26)
    minStroke.Transparency = 0.05
end)
MinRestoreBtn.MouseLeave:Connect(function()
    MinRestoreBtn.BackgroundColor3 = Color3.fromRGB(16, 12, 18)
    minStroke.Transparency = 0.28
end)

-- ลากย้ายตำแหน่งปุ่มเปิด-ปิดได้อิสระ
local UserInputService = game:GetService("UserInputService")
local dragging, dragMoved, dragStart, startPos = false, false, nil, nil
MinRestoreBtn.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragMoved = false
        dragStart = inp.Position
        startPos = MinRestoreBtn.Position
    end
end)
UserInputService.InputChanged:Connect(function(inp)
    if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
        local delta = inp.Position - dragStart
        if delta.Magnitude > 5 then dragMoved = true end
        MinRestoreBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

local is3DOff = false
BtnHide3D.MouseButton1Click:Connect(function()
    is3DOff = not is3DOff
    Backdrop.BackgroundTransparency = is3DOff and 0.02 or 0.34
    st3D.Transparency = is3DOff and 0.05 or 0.7
    pcall(function() RunService:Set3dRenderingEnabled(not is3DOff) end)
end)
BtnMin.MouseButton1Click:Connect(function()
    Backdrop.Visible = false
    MinRestoreBtn.Visible = true
end)
MinRestoreBtn.MouseButton1Click:Connect(function()
    if dragMoved then return end
    Backdrop.Visible = true
    MinRestoreBtn.Visible = false
end)
BtnClose.MouseButton1Click:Connect(function()
    pcall(function() RunService:Set3dRenderingEnabled(true) end)
    ScreenGui:Destroy()
end)

-- Active Status Banner
local Banner, bannerStroke = makeCard(Main, UDim2.fromOffset(870, 72), UDim2.fromOffset(20, 68), THEME.CardBg, THEME.AccentDim, 0.28, 0.25)
bannerStroke.Thickness = 1.4
local LiveDot = Instance.new("Frame")
LiveDot.Size = UDim2.fromOffset(7, 7)
LiveDot.Position = UDim2.fromOffset(382, 14)
LiveDot.AnchorPoint = Vector2.new(0.5, 0.5)
LiveDot.BackgroundColor3 = GREEN_DOT
LiveDot.BorderSizePixel = 0
LiveDot.Parent = Banner
Instance.new("UICorner", LiveDot).CornerRadius = UDim.new(1, 0)
makeLabel(Banner, "LIVE FARMING", UDim2.fromOffset(140, 14), UDim2.fromOffset(394, 7), 9, THEME.AccentBright, Enum.TextXAlignment.Left)
local ActiveTitle = makeLabel(Banner, "ACTIVE: INFINITE FARM", UDim2.fromOffset(850, 26), UDim2.fromOffset(10, 23), 18, THEME.White, Enum.TextXAlignment.Center)
local ActiveSub = makeLabel(Banner, "LV.1 | BEST W0 | PWR 0 | FREE 10x READY", UDim2.fromOffset(850, 14), UDim2.fromOffset(10, 52), 9, THEME.TextMuted, Enum.TextXAlignment.Center)

-- Interactive Feature Toggle Pills (Connected directly to APL_Config.Todo!)
local pillDefs = {
    { label = "SUMMON",  key = "Summon" },
    { label = "TEAM",    key = "Best Team" },
    { label = "UPGRADE", key = "Upgrade Heroes" },
    { label = "MODES",   key = "Story" },
    { label = "PETS",    key = "Pets" },
    { label = "GEAR",    key = "Gear" },
}
for i, pd in ipairs(pillDefs) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(118, 26)
    b.Position = UDim2.fromOffset(88 + (i - 1) * 124, 147)
    b.BackgroundColor3 = THEME.CardBg
    b.BackgroundTransparency = 0.24
    b.Text = ""
    b.AutoButtonColor = false
    b.Parent = Main
    Instance.new("UICorner", b).CornerRadius = UDim.new(1, 0)
    local st = Instance.new("UIStroke", b)
    st.Thickness = 1.2

    local dot = Instance.new("Frame")
    dot.Size = UDim2.fromOffset(6, 6)
    dot.Position = UDim2.fromOffset(15, 13)
    dot.AnchorPoint = Vector2.new(0.5, 0.5)
    dot.BorderSizePixel = 0
    dot.Parent = b
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local lbl = makeLabel(b, pd.label, UDim2.fromOffset(92, 26), UDim2.fromOffset(26, 0), 9, THEME.White, Enum.TextXAlignment.Left)
    local function refreshPill()
        local on = todo[pd.key] == true
        dot.BackgroundColor3 = on and GREEN_DOT or Color3.fromRGB(90, 75, 85)
        lbl.TextColor3 = on and THEME.White or THEME.TextMuted
        st.Color = on and THEME.AccentDim or THEME.BorderSoft
        st.Transparency = on and 0.25 or 0.62
        b.BackgroundColor3 = on and Color3.fromRGB(52, 16, 30) or THEME.CardBg
    end
    refreshPill()
    b.MouseButton1Click:Connect(function()
        todo[pd.key] = not todo[pd.key]
        if pd.key == "Story" then
            todo["Boss Rush"] = todo["Story"]
            todo["Raid"] = todo["Story"]
            todo["World Boss"] = todo["Story"]
        end
        refreshPill()
        addLog(pd.label .. (todo[pd.key] and " ON" or " OFF"))
    end)
end

-- 4 Metric Glass Cards
local metrics = {
    { title = "GEMS",      icon = "i_gem",    col = Color3.fromRGB(90, 210, 255) },
    { title = "ORE",       icon = "h_ore",    col = Color3.fromRGB(255, 200, 120) },
    { title = "CRESTS",    icon = "i_token",  col = THEME.AccentBright },
    { title = "BEST WAVE", icon = "h_trophy", col = Color3.fromRGB(255, 224, 115) },
}
local metricValLbls, metricDeltaLbls = {}, {}
for i, m in ipairs(metrics) do
    local c = makeCard(Main, UDim2.fromOffset(210, 76), UDim2.fromOffset(20 + (i - 1) * 220, 180), THEME.CardBg, THEME.BorderSoft, 0.32, 0.42)
    local iconBox = makeCard(c, UDim2.fromOffset(44, 44), UDim2.fromOffset(12, 16), THEME.SubCardBg, THEME.Border, 0.36, 0.38)
    makeUIIcon(iconBox, m.icon, UDim2.fromOffset(34, 34), UDim2.fromOffset(5, 5))
    makeLabel(c, m.title, UDim2.fromOffset(138, 16), UDim2.fromOffset(64, 7), 11, Color3.fromRGB(220, 208, 216))
    metricValLbls[i] = makeLabel(c, "0", UDim2.fromOffset(138, 26), UDim2.fromOffset(64, 25), 18, m.col)
    metricDeltaLbls[i] = makeLabel(c, "+0 since start", UDim2.fromOffset(138, 16), UDim2.fromOffset(64, 54), 10, THEME.Positive)
end

-- 4 Target Secret/Divine Chase Cards
local targets = {
    { id = "soulking", name = "SOUL KING" },
    { id = "moonfang", name = "MOON FANG" },
    { id = "herox",    name = "NO.1 HERO" },
    { id = "lioness",  name = "LIONESS" },
}
local targetSprites, targetQMarks, targetStatusLbls, targetStrokes = {}, {}, {}, {}
for i, t in ipairs(targets) do
    local c, st = makeCard(Main, UDim2.fromOffset(210, 68), UDim2.fromOffset(20 + (i - 1) * 220, 264), THEME.CardBg, THEME.BorderSoft, 0.34, 0.42)
    targetStrokes[i] = st
    local box = makeCard(c, UDim2.fromOffset(50, 50), UDim2.fromOffset(10, 9), THEME.SilBoxBg, THEME.Border, 0.32, 0.42)
    local sp = Instance.new("ImageLabel")
    sp.Size = UDim2.fromOffset(44, 44)
    sp.Position = UDim2.fromOffset(3, 3)
    sp.BackgroundTransparency = 1
    sp.Parent = box
    setCharSprite(sp, t.id, true, false)
    targetSprites[i] = sp

    local q = makeLabel(box, "?", UDim2.fromScale(1, 1), UDim2.fromOffset(0, 0), 18, THEME.White, Enum.TextXAlignment.Center)
    targetQMarks[i] = q

    makeLabel(c, t.name, UDim2.fromOffset(134, 18), UDim2.fromOffset(66, 12), 11, THEME.White)
    targetStatusLbls[i] = makeLabel(c, "NOT YET", UDim2.fromOffset(134, 24), UDim2.fromOffset(66, 34), 13, Color3.fromRGB(190, 175, 185))
end

-- Bottom 3 Glass Panels
-- 1) Team in use
local TeamCard = makeCard(Main, UDim2.fromOffset(380, 228), UDim2.fromOffset(20, 340), THEME.CardBg, THEME.BorderSoft, 0.34, 0.42)
makeLabel(TeamCard, "| TEAM IN USE", UDim2.fromOffset(300, 18), UDim2.fromOffset(12, 10), 11, THEME.White)

local rarityCols = {
    [1] = Color3.fromRGB(95, 170, 255),
    [2] = Color3.fromRGB(185, 105, 255),
    [3] = Color3.fromRGB(255, 195, 75),
    [4] = THEME.Accent,
}
local teamSlotImgs, teamSlotNames, teamSlotLvs, teamSlotStrokes = {}, {}, {}, {}
for i = 1, 5 do
    local slot, st = makeCard(TeamCard, UDim2.fromOffset(67, 128), UDim2.fromOffset(12 + (i - 1) * 72, 34), THEME.SubCardBg, THEME.BorderSoft, 0.42, 0.35)
    teamSlotStrokes[i] = st
    local img = Instance.new("ImageLabel")
    img.Size = UDim2.fromOffset(59, 68)
    img.Position = UDim2.fromOffset(4, 6)
    img.BackgroundTransparency = 1
    img.ScaleType = Enum.ScaleType.Fit
    pcall(function() img.ResampleMode = Enum.ResamplerMode.Pixelated end)
    img.Parent = slot
    teamSlotImgs[i] = img
    teamSlotNames[i] = makeLabel(slot, i == 5 and "NO PET" or "-", UDim2.fromOffset(61, 28), UDim2.fromOffset(3, 75), 9, THEME.White, Enum.TextXAlignment.Center)
    teamSlotNames[i].TextWrapped = true
    teamSlotLvs[i] = makeLabel(slot, i == 5 and "PET" or "LV.1", UDim2.fromOffset(61, 16), UDim2.fromOffset(3, 106), 10, Color3.fromRGB(210, 198, 206), Enum.TextXAlignment.Center)
end

local OwnedTitle = makeLabel(TeamCard, "CHAMPIONS 0 / 94", UDim2.fromOffset(350, 16), UDim2.fromOffset(12, 168), 11, THEME.White)
local BarBg = Instance.new("Frame")
BarBg.Size = UDim2.fromOffset(356, 7)
BarBg.Position = UDim2.fromOffset(12, 190)
BarBg.BackgroundColor3 = THEME.SubCardBg
BarBg.BackgroundTransparency = 0.25
BarBg.BorderSizePixel = 0
BarBg.Parent = TeamCard
Instance.new("UICorner", BarBg).CornerRadius = UDim.new(1, 0)
local BarFill = Instance.new("Frame")
BarFill.Size = UDim2.fromScale(0, 1)
BarFill.BackgroundColor3 = THEME.Accent
BarFill.BorderSizePixel = 0
BarFill.Parent = BarBg
Instance.new("UICorner", BarFill).CornerRadius = UDim.new(1, 0)
local barGrad = Instance.new("UIGradient", BarFill)
barGrad.Color = ColorSequence.new(THEME.White, THEME.Accent)

local TeamSummary = makeLabel(TeamCard, "M:0  L:0  E:0  R:0", UDim2.fromOffset(356, 18), UDim2.fromOffset(12, 201), 10, Color3.fromRGB(215, 200, 210))

-- 2) In the bag
local BagCard = makeCard(Main, UDim2.fromOffset(238, 228), UDim2.fromOffset(410, 340), THEME.CardBg, THEME.BorderSoft, 0.34, 0.42)
makeLabel(BagCard, "| IN THE BAG", UDim2.fromOffset(210, 18), UDim2.fromOffset(12, 10), 11, THEME.White)

local bagDefs = {
    { label = "SCROLLS", icon = "xs_large", isDirect = false },
    { label = "FRAGS",   icon = "i_anvil",  isDirect = false },
    { label = "PETS",    icon = "i_pets",   isDirect = false },
    { label = "GEAR",    icon = "i_gear",   isDirect = false },
    { label = "EGGS",    icon = "egg_0",    isDirect = true  },
    { label = "KEYS",    icon = "el_light", isDirect = false },
}
local bagValLbls = {}
for i, b in ipairs(bagDefs) do
    local colIdx = (i - 1) % 3
    local rowIdx = math.floor((i - 1) / 3)
    local tile = makeCard(BagCard, UDim2.fromOffset(68, 68), UDim2.fromOffset(12 + colIdx * 73, 34 + rowIdx * 74), THEME.SubCardBg, THEME.BorderSoft, 0.42, 0.48)
    if b.isDirect then
        local img = Instance.new("ImageLabel")
        img.Size = UDim2.fromOffset(28, 28)
        img.Position = UDim2.fromOffset(20, 5)
        img.BackgroundTransparency = 1
        img.ScaleType = Enum.ScaleType.Fit
        pcall(function() img.ResampleMode = Enum.ResamplerMode.Pixelated end)
        pcall(function() img.Image = Assets.Id(b.icon) end)
        img.Parent = tile
    else
        makeUIIcon(tile, b.icon, UDim2.fromOffset(28, 28), UDim2.fromOffset(20, 5))
    end
    bagValLbls[i] = makeLabel(tile, "0", UDim2.fromOffset(62, 18), UDim2.fromOffset(3, 34), 12, THEME.White, Enum.TextXAlignment.Center)
    makeLabel(tile, b.label, UDim2.fromOffset(62, 14), UDim2.fromOffset(3, 52), 9, Color3.fromRGB(215, 202, 210), Enum.TextXAlignment.Center)
end

local InvSummaryCard = makeCard(BagCard, UDim2.fromOffset(214, 34), UDim2.fromOffset(12, 184), THEME.SubCardBg, THEME.AccentDim, 0.35, 0.35)
makeUIIcon(InvSummaryCard, "i_bag", UDim2.fromOffset(22, 22), UDim2.fromOffset(8, 6))
local InvSummaryLbl = makeLabel(InvSummaryCard, "C:0 | G:0 | P:0", UDim2.fromOffset(172, 24), UDim2.fromOffset(36, 5), 10, THEME.White)

-- 3) Live log
local LogCard = makeCard(Main, UDim2.fromOffset(232, 228), UDim2.fromOffset(658, 340), THEME.CardBg, THEME.BorderSoft, 0.34, 0.42)
makeLabel(LogCard, "| LIVE LOG", UDim2.fromOffset(206, 18), UDim2.fromOffset(12, 10), 12, THEME.White)
local LogBody = makeLabel(LogCard, "Waiting...", UDim2.fromOffset(208, 182), UDim2.fromOffset(12, 36), 10, Color3.fromRGB(255, 195, 212))
LogBody.TextYAlignment = Enum.TextYAlignment.Top
LogBody.ClipsDescendants = true

--// ====================================================================
--// 6. LIVE DASHBOARD UPDATER (1Hz - ULTRA LOW CPU)
--// ====================================================================
local totalChars = 0
for _ in pairs(Defs.Chars or {}) do totalChars = totalChars + 1 end
if totalChars == 0 then totalChars = 94 end

local startTime = os.clock()
local startStats, prevStats = nil, nil
local earnedGems, earnedOre, earnedCrest = 0, 0, 0
local fps, frameCount, lastFpsAt = 60, 0, os.clock()
local fpsConn
fpsConn = RunService.RenderStepped:Connect(function()
    if not ScreenGui.Parent then
        if fpsConn then fpsConn:Disconnect() end
        return
    end
    frameCount = frameCount + 1
    local now = os.clock()
    if now - lastFpsAt >= 1 then
        fps = math.floor(frameCount / (now - lastFpsAt))
        frameCount = 0
        lastFpsAt = now
    end
end)

task.spawn(function()
    while ScreenGui.Parent do
        local elapsed = math.floor(os.clock() - startTime)
        local h = math.floor(elapsed / 3600)
        local m = math.floor((elapsed % 3600) / 60)
        local s = elapsed % 60
        local ping = 0
        pcall(function() ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()) end)
        PlayerSub.Text = string.format("%02d:%02d:%02d | %d FPS | %dms", h, m, s, fps, ping)
        ActiveTitle.Text = "ACTIVE: " .. tostring(currentActivity)

        local data = getPlayerData()
        if data then
            local gems = tonumber(data.gems) or 0
            local ore = tonumber(data.ore) or 0
            local crest = tonumber(data.crestTokens) or 0
            local best = tonumber(data.best) or 0
            local lvl = tonumber(data.level) or 1
            local pwr = getTeamPower(data)

            if not startStats then
                startStats = { gems = gems, ore = ore, crest = crest, best = best }
                prevStats = { gems = gems, ore = ore, crest = crest, best = best }
            end
            if gems > prevStats.gems then
                local dg = gems - prevStats.gems
                earnedGems = earnedGems + dg
                addLog("+" .. fmtNum(dg) .. " Gems")
            end
            if ore > prevStats.ore then
                local do_ = ore - prevStats.ore
                earnedOre = earnedOre + do_
                addLog("+" .. fmtNum(do_) .. " Ore")
            end
            if crest > prevStats.crest then
                local dc = crest - prevStats.crest
                earnedCrest = earnedCrest + dc
                addLog("+" .. fmtNum(dc) .. " Crests")
            end
            if best > prevStats.best then addLog("Best Wave -> " .. tostring(best)) end
            prevStats = { gems = gems, ore = ore, crest = crest, best = best }

            local freeTxt = "WAIT"
            if Defs.FreeLeft then
                local ok, fl = pcall(Defs.FreeLeft, data, serverNow())
                if ok and type(fl) == "number" then
                    freeTxt = fl <= 0 and "READY!" or string.format("%dh%dm", math.floor(fl / 3600), math.floor((fl % 3600) / 60))
                end
            end
            ActiveSub.Text = string.format("LV.%d | BEST W%d | PWR %s | FREE:%s", lvl, best, fmtNum(pwr), freeTxt)

            metricValLbls[1].Text = fmtNum(gems)
            metricDeltaLbls[1].Text = "+" .. fmtNum(earnedGems) .. " farmed"
            metricValLbls[2].Text = fmtNum(ore)
            metricDeltaLbls[2].Text = "+" .. fmtNum(earnedOre) .. " farmed"
            metricValLbls[3].Text = fmtNum(crest)
            metricDeltaLbls[3].Text = "+" .. fmtNum(earnedCrest) .. " farmed"
            metricValLbls[4].Text = fmtNum(best)
            metricDeltaLbls[4].Text = best > startStats.best and ("+" .. (best - startStats.best) .. " new!") or "no change yet"

            local owned = type(data.owned) == "table" and data.owned or {}
            local dupes = type(data.dupes) == "table" and data.dupes or {}
            local evoTbl = type(data.evo) == "table" and data.evo or {}
            for i, t in ipairs(targets) do
                local stackCnt = 0
                if PetsMod and PetsMod.Eggs then
                    local okSt, sc = gameCall(PetsMod.Eggs, data, "sc_" .. t.id)
                    if okSt and type(sc) == "number" then stackCnt = sc end
                end
                local ownedCntT = owned[t.id] and ((tonumber(dupes[t.id]) or 0) + 1) or 0
                local totalCnt = ownedCntT + stackCnt
                if totalCnt > 0 then
                    targetStatusLbls[i].Text = (stackCnt > 0 and ownedCntT == 0)
                        and ("TRADE (x" .. totalCnt .. ")")
                        or ("OWNED (x" .. totalCnt .. ")")
                    targetStatusLbls[i].TextColor3 = THEME.Positive
                    targetStrokes[i].Color = THEME.Accent
                    setCharSprite(targetSprites[i], t.id, false, evoTbl[t.id] == true)
                    targetQMarks[i].Visible = false
                else
                    targetStatusLbls[i].Text = "NOT YET"
                    targetStatusLbls[i].TextColor3 = Color3.fromRGB(190, 175, 185)
                    targetStrokes[i].Color = THEME.BorderSoft
                    setCharSprite(targetSprites[i], t.id, true, false)
                    targetQMarks[i].Visible = true
                end
            end

            local chars = Defs.Chars or {}
            local lvTbl = type(data.lv) == "table" and data.lv or {}
            local team = type(data.team) == "table" and data.team or {}
            for i = 1, 4 do
                local id = team[i]
                if id then
                    local def = chars[id]
                    local nm = (type(def) == "table" and def.name) or id
                    local r = (type(def) == "table" and tonumber(def.rarity)) or 1
                    local ulv = tonumber(lvTbl[id]) or 1
                    setCharSprite(teamSlotImgs[i], id, false, evoTbl[id] == true)
                    teamSlotNames[i].Text = nm
                    teamSlotLvs[i].Text = "LV." .. ulv
                    teamSlotStrokes[i].Color = rarityCols[r] or THEME.AccentBright
                else
                    teamSlotImgs[i].Image = ""
                    teamSlotNames[i].Text = "EMPTY"
                    teamSlotLvs[i].Text = "-"
                    teamSlotStrokes[i].Color = THEME.BorderSoft
                end
            end

            local petEquipped = nil
            local petBag = type(data.petBag) == "table" and data.petBag or {}
            if data.petId and data.petId ~= "" then
                for uid, p in pairs(petBag) do
                    if type(p) == "table" and (p.id == data.petId or p.uid == data.petId or uid == data.petId) then
                        petEquipped = p
                        break
                    end
                end
            end
            if petEquipped and PetsMod and PetsMod.Def then
                local pkey = petEquipped.k or petEquipped.t
                local pdef = PetsMod.Def(pkey)
                teamSlotNames[5].Text = (pdef and pdef.name) or tostring(pkey or "PET")
                teamSlotLvs[5].Text = "PET *" .. tostring(petEquipped.st or petEquipped.stars or 1)
                teamSlotStrokes[5].Color = rarityCols[(pdef and pdef.rarity) or 2] or THEME.Accent
                pcall(function()
                    local imgKey = petEquipped.sh and (tostring(pkey) .. "_s") or tostring(pkey)
                    local aid = Assets.Id(imgKey)
                    if aid == "" then aid = Assets.Id(tostring(pkey)) end
                    teamSlotImgs[5].Image = aid
                    teamSlotImgs[5].ImageRectOffset = Vector2.new(0, 0)
                    teamSlotImgs[5].ImageRectSize = Vector2.new(0, 0)
                end)
            else
                pcall(function()
                    local off, sz, key = Assets.UIIcon("i_pets")
                    teamSlotImgs[5].Image = Assets.Id(key)
                    teamSlotImgs[5].ImageRectOffset = off
                    teamSlotImgs[5].ImageRectSize = sz
                end)
                teamSlotNames[5].Text = "NO PET"
                teamSlotLvs[5].Text = "PET"
                teamSlotStrokes[5].Color = THEME.BorderSoft
            end

            local ownedCnt, r4, r3, r2, r1 = 0, 0, 0, 0, 0
            for id, v in pairs(owned) do
                if v then
                    ownedCnt = ownedCnt + 1
                    local def = chars[id]
                    local r = (type(def) == "table" and tonumber(def.rarity)) or 1
                    if r >= 4 then r4 = r4 + 1 elseif r == 3 then r3 = r3 + 1 elseif r == 2 then r2 = r2 + 1 else r1 = r1 + 1 end
                end
            end
            OwnedTitle.Text = string.format("CHAMPIONS %d / %d", ownedCnt, totalChars)
            BarFill.Size = UDim2.fromScale(math.clamp(ownedCnt / totalChars, 0, 1), 1)
            TeamSummary.Text = string.format("MYTHIC:%d  LEG:%d  EPIC:%d  RARE:%d", r4, r3, r2, r1)

            local petCnt, gearCnt = 0, 0
            for _ in pairs(petBag) do petCnt = petCnt + 1 end
            for _ in pairs(type(data.gear) == "table" and data.gear or {}) do gearCnt = gearCnt + 1 end
            bagValLbls[1].Text = fmtNum(sumTbl(data.scrolls))
            bagValLbls[2].Text = fmtNum(sumTbl(data.frags))
            bagValLbls[3].Text = tostring(petCnt)
            bagValLbls[4].Text = tostring(gearCnt)
            bagValLbls[5].Text = tostring((tonumber(data.petEggs) or 0) + (tonumber(data.beastEggs) or 0))
            bagValLbls[6].Text = tostring(tonumber(data.elemKeys) or 0)
            InvSummaryLbl.Text = string.format("C:%d | G:%d | P:%d", ownedCnt, gearCnt, petCnt)
        end

        LogBody.Text = table.concat(logLines, "\n")
        task.wait(1)
    end
end)
end)

--// ====================================================================
--// 6. SLEEPLIB INTERACTIVE GUI (ALL GAME FEATURES — TOGGLE: RightControl)
--// ====================================================================
task.spawn(function()
    local tWait = os.clock()
    while not licenseState.valid and os.clock() - tWait < 20 do task.wait(0.25) end
    if not licenseState.valid then return end

    local okLib, SleepLib = pcall(function()
        return loadstring(game:HttpGet("https://raw.githubusercontent.com/sleephub-dev/sleephub/main/sleeplib.lua"))()
    end)
    if not (okLib and type(SleepLib) == "table" and type(SleepLib.CreateWindow) == "function") then
        return
    end

    local Window = SleepLib:CreateWindow({
        Title = "Sleep HUB",
        Subtitle = "Anime Pixel Legends",
        Tier = "EXP: " .. tostring(licenseState.expiryText or "Lifetime"),
        HideKey = Enum.KeyCode.RightControl,
    })

    -- ============================================================
    -- หมวด 1: Farming
    -- ============================================================
    Window:AddCategory("Farming")

    local TabFarm = Window:AddTab({ Name = "Auto Farm", Icon = "rocket" })
    local FarmL = TabFarm:AddSection("left", { Title = "Combat Modes", Description = "Story, Boss Rush, World Boss & Speed" })
    local FarmR = TabFarm:AddSection("right", { Title = "Raid & Live Status", Description = "Raid bosses, difficulty & live activity" })

    local liveStatusObj = FarmR:AddStatus({ Label = "Activity", Text = tostring(currentActivity or "IDLE") })

    FarmL:AddDropdown({
        Label = "Preset Mode",
        Options = { "All", "Secret", "Egg", "Raid", "Gem", "Pixelmas" },
        Default = "All",
        Multi = false,
        Callback = function(sel)
            local m = string.lower(tostring(sel or "all"))
            if m == "all" then
                cfg.ModeName = "ALL-IN-ONE"
                todo["Story"] = true; todo["Boss Rush"] = true; todo["Raid"] = true; todo["World Boss"] = true
                todo["Elemental Rush"] = true; todo["Summon"] = true; todo["Upgrade Gear"] = true; todo["Krampus"] = false
                cfg.BossRushStopAt = 0
            elseif m == "secret" then
                cfg.ModeName = "SECRET HUNTER"
                todo["Story"] = true; todo["Boss Rush"] = false; todo["Raid"] = false; todo["World Boss"] = true
                todo["Elemental Rush"] = false; todo["Summon"] = true; todo["Upgrade Gear"] = false; todo["Krampus"] = false
                cfg.HatchBeastEggs = true
            elseif m == "egg" then
                cfg.ModeName = "EGG HUNTER"
                todo["Story"] = true; todo["Boss Rush"] = true; todo["Raid"] = false; todo["World Boss"] = true
                todo["Elemental Rush"] = false; todo["Summon"] = true; todo["Krampus"] = false
                cfg.BossRushStopAt = 0; cfg.HatchBeastEggs = false
            elseif m == "raid" then
                cfg.ModeName = "RAID HUNTER"
                todo["Story"] = false; todo["Boss Rush"] = false; todo["Raid"] = true; todo["World Boss"] = true
                todo["Elemental Rush"] = false; todo["Krampus"] = false
            elseif m == "gem" then
                cfg.ModeName = "GEM FARMER"
                todo["Story"] = false; todo["Boss Rush"] = true; todo["Raid"] = true; todo["World Boss"] = true
                todo["Elemental Rush"] = false; todo["Summon"] = false; todo["Upgrade Gear"] = false; todo["Krampus"] = false
                cfg.BossRushStopAt = 9; cfg.RaidMinDiff = 1; cfg.RaidMaxDiff = 1
            elseif m == "pixelmas" then
                cfg.ModeName = "PIXELMAS EVENT"
                todo["Story"] = false; todo["Boss Rush"] = false; todo["Raid"] = false; todo["World Boss"] = true
                todo["Elemental Rush"] = false; todo["Krampus"] = true; todo["Pixelmas"] = true; todo["PixelmasCrystal"] = true
            end
            addLog("GUI Mode -> " .. tostring(cfg.ModeName))
        end,
    })

    FarmL:AddToggle({ Label = "Auto Story", Default = todo["Story"] == true, Callback = function(v) todo["Story"] = v end })
    FarmL:AddDropdown({
        Label = "Story Max Difficulty",
        Options = { "1 - Normal", "2 - Hard", "3 - Nightmare", "4 - Abyss" },
        Default = (cfg.StoryMaxDiff == 1 and "1 - Normal") or (cfg.StoryMaxDiff == 2 and "2 - Hard") or (cfg.StoryMaxDiff == 3 and "3 - Nightmare") or "4 - Abyss",
        Multi = false,
        Callback = function(sel) cfg.StoryMaxDiff = tonumber(tostring(sel):match("^(%d+)")) or 4 end,
    })
    FarmL:AddToggle({ Label = "Auto Boss Rush", Default = todo["Boss Rush"] == true, Callback = function(v) todo["Boss Rush"] = v end })
    FarmL:AddDropdown({
        Label = "Boss Rush Stop At",
        Options = { "0 - Full 10/10 (Beast Egg)", "9 - Stop 9/10 (Gem Loop +4,150)" },
        Default = (tonumber(cfg.BossRushStopAt) == 9) and "9 - Stop 9/10 (Gem Loop +4,150)" or "0 - Full 10/10 (Beast Egg)",
        Multi = false,
        Callback = function(sel) cfg.BossRushStopAt = tonumber(tostring(sel):match("^(%d+)")) or 0 end,
    })
    FarmL:AddToggle({ Label = "Auto World Boss", Default = todo["World Boss"] == true, Callback = function(v) todo["World Boss"] = v end })
    FarmL:AddToggle({
        Label = "Auto Fight Secret Boss",
        Default = cfg.AutoSecretBoss ~= false,
        Callback = function(v)
            cfg.AutoSecretBoss = v
            safeFire("Setting", "opt", { "sbIgnore", false })
            safeFire("Setting", "opt", { "sbAuto", v == true })
        end,
    })
    FarmL:AddToggle({ Label = "Auto Elemental Rush", Default = todo["Elemental Rush"] == true, Callback = function(v) todo["Elemental Rush"] = v end })
    FarmL:AddToggle({ Label = "Auto 2x Speed", Default = cfg.AutoSpeed2x ~= false, Callback = function(v) cfg.AutoSpeed2x = v end })

    FarmR:AddToggle({ Label = "Auto Raid", Default = todo["Raid"] == true, Callback = function(v) todo["Raid"] = v end })
    FarmR:AddDropdown({
        Label = "Raid Min Difficulty",
        Options = { "1 - Normal", "2 - Nightmare", "3 - Abyss" },
        Default = (cfg.RaidMinDiff == 1 and "1 - Normal") or (cfg.RaidMinDiff == 3 and "3 - Abyss") or "2 - Nightmare",
        Multi = false,
        Callback = function(sel) cfg.RaidMinDiff = tonumber(tostring(sel):match("^(%d+)")) or 1 end,
    })
    FarmR:AddDropdown({
        Label = "Raid Max Difficulty",
        Options = { "1 - Normal", "2 - Nightmare", "3 - Abyss" },
        Default = (cfg.RaidMaxDiff == 1 and "1 - Normal") or (cfg.RaidMaxDiff == 2 and "2 - Nightmare") or "3 - Abyss",
        Multi = false,
        Callback = function(sel) cfg.RaidMaxDiff = tonumber(tostring(sel):match("^(%d+)")) or 3 end,
    })
    FarmR:AddDropdown({
        Label = "Target Raid Bosses",
        Options = { "Owl Empress", "Siege Golem", "Arsenal Horror", "Twin Devils" },
        Default = (type(cfg.RaidBosses) == "table" and #cfg.RaidBosses > 0) and cfg.RaidBosses or { "Owl Empress", "Siege Golem", "Arsenal Horror" },
        Multi = true,
        Callback = function(list)
            if type(list) == "table" then cfg.RaidBosses = list end
        end,
    })

    -- Tab 2: Pixelmas Event
    local TabPixelmas = Window:AddTab({ Name = "Pixelmas", Icon = "compass" })
    local PxL = TabPixelmas:AddSection("left", { Title = "Krampus Winter Raid", Description = "Hunt Frost Shards & Glacier Leash" })
    local PxR = TabPixelmas:AddSection("right", { Title = "Quests, Crystal & Eggs", Description = "Frost Chimera & Winter Eggs" })

    PxL:AddToggle({ Label = "Auto Krampus Raid", Default = todo["Krampus"] == true, Callback = function(v) todo["Krampus"] = v end })
    PxL:AddDropdown({
        Label = "Krampus Difficulty",
        Options = { "0 - Auto Highest", "1 - Normal (35K)", "2 - Nightmare (81K)", "3 - Blizzard (158K)" },
        Default = (cfg.KrampusDiff == 1 and "1 - Normal (35K)") or (cfg.KrampusDiff == 2 and "2 - Nightmare (81K)") or (cfg.KrampusDiff == 3 and "3 - Blizzard (158K)") or "0 - Auto Highest",
        Multi = false,
        Callback = function(sel) cfg.KrampusDiff = tonumber(tostring(sel):match("^(%d+)")) or 0 end,
    })
    PxR:AddToggle({ Label = "Auto Claim Pixelmas Quests", Default = todo["Pixelmas"] ~= false, Callback = function(v) todo["Pixelmas"] = v end })
    PxR:AddToggle({ Label = "Auto Spin Pixelmas Crystal", Default = todo["PixelmasCrystal"] ~= false, Callback = function(v) todo["PixelmasCrystal"] = v end })
    PxR:AddToggle({ Label = "Auto Hatch Winter Eggs", Default = cfg.HatchWinterEggs == true, Callback = function(v) cfg.HatchWinterEggs = v end })

    -- ============================================================
    -- หมวด 2: Progression
    -- ============================================================
    Window:AddCategory("Progression")

    local TabSummon = Window:AddTab({ Name = "Summon & Team", Icon = "gamepad" })
    local SumL = TabSummon:AddSection("left", { Title = "Auto Summon", Description = "Banner & Gem Reserve" })
    local SumR = TabSummon:AddSection("right", { Title = "Team & Upgrades", Description = "Meta Team, Evolve, Crest & Bond" })

    SumL:AddToggle({ Label = "Auto Summon", Default = todo["Summon"] == true, Callback = function(v) todo["Summon"] = v end })
    SumL:AddDropdown({
        Label = "Summon Banner",
        Options = { "Standard", "Limited" },
        Default = (string.lower(tostring(cfg.SummonBanner or "standard")) == "limited") and "Limited" or "Standard",
        Multi = false,
        Callback = function(sel) cfg.SummonBanner = tostring(sel or "Standard") end,
    })
    SumL:AddTextbox({
        Label = "Gem Reserve",
        Default = tostring(cfg.GemReserve or 0),
        Placeholder = "0",
        Callback = function(txt) cfg.GemReserve = tonumber(txt) or 0 end,
    })
    SumR:AddToggle({ Label = "Auto Best Team", Default = todo["Best Team"] == true, Callback = function(v) todo["Best Team"] = v end })
    SumR:AddDropdown({
        Label = "Team Preset",
        Options = { "Meta (Balanced)", "Fighter4 (Fast Farm)", "Power (Top 4)" },
        Default = (string.lower(tostring(cfg.TeamPreset or "meta")):find("fight") and "Fighter4 (Fast Farm)")
            or (string.lower(tostring(cfg.TeamPreset or "meta")) == "power" and "Power (Top 4)")
            or "Meta (Balanced)",
        Multi = false,
        Callback = function(sel)
            local s = tostring(sel or "Meta")
            cfg.TeamPreset = s:match("^([%w]+)") or "Meta"
        end,
    })
    SumR:AddToggle({ Label = "Auto Upgrade & Evolve", Default = todo["Upgrade Heroes"] == true, Callback = function(v) todo["Upgrade Heroes"] = v end })
    SumR:AddToggle({ Label = "Auto Roll Crest", Default = todo["Crest"] == true, Callback = function(v) todo["Crest"] = v end })
    SumR:AddToggle({ Label = "Auto Bond Farm (+45K Gems)", Default = todo["Bond"] == true, Callback = function(v) todo["Bond"] = v end })

    local TabPets = Window:AddTab({ Name = "Pets & Rewards", Icon = "macro" })
    local PetL = TabPets:AddSection("left", { Title = "Pets & Gear", Description = "Hatching, Equip & Salvage" })
    local PetR = TabPets:AddSection("right", { Title = "Daily Rewards & Guild", Description = "Quests, Guild, Shop & Codes" })

    PetL:AddToggle({ Label = "Auto Hatch & Equip Pets", Default = todo["Pets"] == true, Callback = function(v) todo["Pets"] = v end })
    PetL:AddToggle({ Label = "Auto Hatch Beast Eggs", Default = cfg.HatchBeastEggs == true, Callback = function(v) cfg.HatchBeastEggs = v end })
    PetL:AddToggle({ Label = "Auto Sell Spare Pets", Default = cfg.SellSparePets ~= false, Callback = function(v) cfg.SellSparePets = v end })
    PetL:AddToggle({ Label = "Auto Equip Best Gear", Default = todo["Gear"] == true, Callback = function(v) todo["Gear"] = v end })
    PetL:AddToggle({ Label = "Auto Upgrade Gear", Default = todo["Upgrade Gear"] == true, Callback = function(v) todo["Upgrade Gear"] = v end })
    PetL:AddDropdown({
        Label = "Auto Salvage Gear",
        Options = { "None", "Common", "Rare", "Epic", "Legendary" },
        Default = tostring(cfg.SalvageGear or "Common"),
        Multi = false,
        Callback = function(sel) cfg.SalvageGear = tostring(sel or "Common") end,
    })
    PetL:AddDropdown({
        Label = "Salvage Max Grade",
        Options = { "All", "A (Keep S/S+)", "B (Keep A+)", "C (Keep B+)", "D (Only D)" },
        Default = tostring(cfg.SalvageMaxGrade or "All"),
        Multi = false,
        Callback = function(sel)
            local s = tostring(sel or "All")
            cfg.SalvageMaxGrade = s:match("^([A-Za-z]+)") or "All"
        end,
    })

    PetR:AddToggle({ Label = "Auto Claim Rewards", Default = todo["Claim Rewards"] ~= false, Callback = function(v) todo["Claim Rewards"] = v end })
    PetR:AddToggle({ Label = "Auto Guild Check-in & Boss", Default = todo["Guild"] ~= false, Callback = function(v) todo["Guild"] = v end })
    PetR:AddToggle({ Label = "Auto Token Shop", Default = todo["Token Shop"] ~= false, Callback = function(v) todo["Token Shop"] = v end })
    PetR:AddToggle({ Label = "Auto Eat Ramen Buff", Default = todo["Ramen"] ~= false, Callback = function(v) todo["Ramen"] = v end })
    PetR:AddToggle({ Label = "Auto Tavern", Default = todo["Tavern"] ~= false, Callback = function(v) todo["Tavern"] = v end })
    PetR:AddButton({
        Label = "Redeem All Codes Now",
        Callback = function()
            local d = getPlayerData()
            if d then task.spawn(Farm.doRedeemCodes, d); addLog("Redeeming codes...") end
        end,
    })

    -- ============================================================
    -- หมวด 3: Trade & Utilities
    -- ============================================================
    Window:AddCategory("Utilities")

    local TabTrade = Window:AddTab({ Name = "Auto Trade", Icon = "globe" })
    local TrL = TabTrade:AddSection("left", { Title = "Cross-Server Trade", Description = "Auto send items to main account" })
    local TrR = TabTrade:AddSection("right", { Title = "Items to Trade", Description = "Select valuable items to send" })
    cfg.AutoTrade = type(cfg.AutoTrade) == "table" and cfg.AutoTrade or {}
    cfg.AutoTrade.Items = type(cfg.AutoTrade.Items) == "table" and cfg.AutoTrade.Items or {}

    TrL:AddToggle({ Label = "Enable Auto Trade", Default = cfg.AutoTrade.Enabled == true, Callback = function(v) cfg.AutoTrade.Enabled = v end })
    TrL:AddTextbox({
        Label = "Receiver Username",
        Default = tostring(cfg.AutoTrade.ReceiverName or ""),
        Placeholder = "Main Roblox Username...",
        Callback = function(txt) cfg.AutoTrade.ReceiverName = tostring(txt or "") end,
    })
    TrL:AddToggle({ Label = "Auto Join Receiver", Default = cfg.AutoTrade.AutoTeleport ~= false, Callback = function(v) cfg.AutoTrade.AutoTeleport = v end })
    TrL:AddToggle({ Label = "Hop Server After Trade", Default = cfg.AutoTrade.HopAfterTrade ~= false, Callback = function(v) cfg.AutoTrade.HopAfterTrade = v end })

    TrR:AddToggle({ Label = "Secret Units", Default = cfg.AutoTrade.Items.SecretUnits ~= false, Callback = function(v) cfg.AutoTrade.Items.SecretUnits = v end })
    TrR:AddToggle({ Label = "Secret Gear (incl. Glacier Leash)", Default = cfg.AutoTrade.Items.SecretGear ~= false, Callback = function(v) cfg.AutoTrade.Items.SecretGear = v end })
    TrR:AddToggle({ Label = "Rare Pets (incl. Frost Chimera)", Default = cfg.AutoTrade.Items.RarePets ~= false, Callback = function(v) cfg.AutoTrade.Items.RarePets = v end })
    TrR:AddToggle({ Label = "Beast Eggs", Default = cfg.AutoTrade.Items.BeastEggs ~= false, Callback = function(v) cfg.AutoTrade.Items.BeastEggs = v end })
    TrR:AddToggle({ Label = "Winter Eggs", Default = cfg.AutoTrade.Items.WinterEggs ~= false, Callback = function(v) cfg.AutoTrade.Items.WinterEggs = v end })
    TrR:AddToggle({ Label = "Elem Keys", Default = cfg.AutoTrade.Items.ElemKeys ~= false, Callback = function(v) cfg.AutoTrade.Items.ElemKeys = v end })

    local TabSettings = Window:AddTab({ Name = "Settings", Icon = "settings" })
    local SetL = TabSettings:AddSection("left", { Title = "Performance", Description = "FPS Cap & Black Screen" })
    local SetR = TabSettings:AddSection("right", { Title = "Server & Dashboard", Description = "Quick actions" })

    SetL:AddToggle({
        Label = "Black Screen (3D Render OFF)",
        Default = cfg.Disable3DRender == true,
        Callback = function(v)
            cfg.Disable3DRender = v
            pcall(function() RunService:Set3dRenderingEnabled(not v) end)
        end,
    })
    SetL:AddDropdown({
        Label = "FPS Cap",
        Options = { "10", "15", "30", "60" },
        Default = tostring(cfg.FpsCap or 10),
        Multi = false,
        Callback = function(sel)
            local f = tonumber(sel) or 10
            cfg.FpsCap = f
            if typeof(setfpscap) == "function" then pcall(setfpscap, f) end
        end,
    })
    SetR:AddButton({
        Label = "Rejoin Server",
        Callback = function()
            pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end)
        end,
    })
    SetR:AddButton({
        Label = "Copy Web Dashboard URL",
        Callback = function()
            if typeof(setclipboard) == "function" then pcall(setclipboard, "https://dashboard.sleephub.workers.dev/") end
            addLog("Copied Dashboard URL!")
        end,
    })

    -- Live Status updater
    task.spawn(function()
        while licenseState.valid do
            pcall(function()
                if liveStatusObj and type(liveStatusObj.SetText) == "function" then
                    local d = getPlayerData()
                    local g = d and fmtNum(d.gems or 0) or "0"
                    liveStatusObj:SetText(tostring(currentActivity or "IDLE") .. " | Gems: " .. g, Color3.fromRGB(74, 222, 128))
                end
            end)
            task.wait(2)
        end
    end)
end)
