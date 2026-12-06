-- Accents core: chat output, the accent list, and this character's settings.
--
-- An accent is one file in Accents/, registered with ns.Accent{...}:
--   key     = "dwarf"                    saved in settings, used by /accents
--   title   = "Dwarf"                    shown on the settings page
--   races   = { "Dwarf" }                race file names (UnitRace's 2nd return)
--                                        that start on this accent
--   light   = { words = {}, phrases = {}, rules = {}, ing = false }
--   heavy   = { same; added on top of light, and wins where both have a word }
-- words:   whole words, lower case: ["you"] = "ye". "" drops the word.
-- phrases: several words, lower case: ["going to"] = "gonnae". Run first.
-- rules:   { pattern, replacement } run in order on any word not in words,
--          lower case: { "^th", "z" }.
-- ing:     true turns "-ing" into "-in'" (morning -> mornin'; thing stays).
-- Results keep the typed word's case: You -> Ye, YOU -> YE.

local _, ns = ...

ns.accents = {}      -- in .toc order
ns.accentByKey = {}

function ns.Print(message)
    DEFAULT_CHAT_FRAME:AddMessage("|cff33ff99Accents|r: " .. message)
end

function ns.Loaded(addon)
    local isLoaded = (C_AddOns and C_AddOns.IsAddOnLoaded) or IsAddOnLoaded
    return isLoaded ~= nil and isLoaded(addon) and true or false
end

local function Copy(t)
    local out = {}
    for k, v in pairs(t or {}) do
        out[k] = v
    end
    return out
end

-- Heavy is light plus heavy, so each strength is one complete table.
function ns.Accent(def)
    local light = def.light or {}
    local heavy = def.heavy or {}
    local function Strength(parts)
        local words, phrases, rules = {}, {}, {}
        local ing = false
        for _, part in ipairs(parts) do
            for k, v in pairs(part.words or {}) do words[k] = v end
            for k, v in pairs(part.phrases or {}) do phrases[k] = v end
            for _, rule in ipairs(part.rules or {}) do rules[#rules + 1] = rule end
            ing = ing or part.ing or false
        end
        return { words = words, phrases = phrases, rules = rules, ing = ing }
    end
    local accent = {
        key = def.key,
        title = def.title,
        races = def.races or {},
        light = Strength({ light }),
        heavy = Strength({ light, heavy }),
    }
    ns.accents[#ns.accents + 1] = accent
    ns.accentByKey[accent.key] = accent
    return accent
end

-- Settings ---------------------------------------------------------------
-- AccentsCharDB (per character), filled in at ADDON_LOADED:
--   enabled   true      the switch for this character
--   accent    "dwarf"   an accent key, or "none"
--   strength  "light" or "heavy"
--   onlyIC    true      only while TRP3 says In Character
--   tidy      true      fix common typos in any chat, IC or OOC
--   channels  { SAY = true, ... }   see ns.CHANNELS
--   greeted   true      the first-login note was shown

ns.CHANNELS = {
    { key = "SAY", title = "Say" },
    { key = "YELL", title = "Yell" },
    { key = "EMOTE", title = "Emote (only the \"quoted\" speech)" },
    { key = "PARTY", title = "Party and instance" },
    { key = "RAID", title = "Raid" },
    { key = "GUILD", title = "Guild and officer" },
    { key = "WHISPER", title = "Whispers" },
}
local DEFAULT_CHANNELS = { SAY = true, YELL = true, EMOTE = true }

-- The accent a race starts on; races not listed get "none".
function ns.RaceAccent()
    local _, race = UnitRace("player")
    for _, accent in ipairs(ns.accents) do
        for _, r in ipairs(accent.races) do
            if r == race then
                return accent.key
            end
        end
    end
    return "none"
end

function ns.DB()
    AccentsCharDB = AccentsCharDB or {}
    local db = AccentsCharDB
    if db.enabled == nil then db.enabled = true end
    if db.accent == nil or (db.accent ~= "none" and not ns.accentByKey[db.accent]) then
        db.accent = ns.RaceAccent()
    end
    if db.strength ~= "heavy" then db.strength = "light" end
    if db.onlyIC == nil then db.onlyIC = true end
    if db.tidy == nil then db.tidy = true end
    if type(db.channels) ~= "table" then
        db.channels = Copy(DEFAULT_CHANNELS)
    end
    return db
end

function ns.Current()
    local db = ns.DB()
    return ns.accentByKey[db.accent], db.strength
end

function ns.AccentTitle(key)
    local accent = ns.accentByKey[key]
    return accent and accent.title or "None"
end

-- TRP3 ---------------------------------------------------------------------

function ns.HasTRP3()
    return type(AddOn_TotalRP3) == "table" and type(AddOn_TotalRP3.Player) == "table"
        and type(AddOn_TotalRP3.Player.GetCurrentUser) == "function"
end

-- true/false from TRP3, or nil when TRP3 can't say.
function ns.IsInCharacter()
    if not ns.HasTRP3() then
        return nil
    end
    local ok, ic = pcall(function()
        return AddOn_TotalRP3.Player.GetCurrentUser():IsInCharacter()
    end)
    if ok then
        return ic and true or false
    end
    return nil
end

-- Is the accent on right now? Second value says why not.
function ns.IsActive()
    local db = ns.DB()
    if not db.enabled then
        return false, "switched off"
    end
    if not ns.accentByKey[db.accent] then
        return false, "no accent picked"
    end
    if db.onlyIC then
        local ic = ns.IsInCharacter()
        if ic == false then
            return false, "you're OOC"
        end
    end
    return true
end

function ns.StatusText()
    local db = ns.DB()
    local on, why = ns.IsActive()
    local what = ns.AccentTitle(db.accent) .. " (" .. db.strength .. ")"
    if on then
        local ic = ns.IsInCharacter()
        return "|cff33ff33On|r: " .. what .. (ic and ", you're IC" or "")
    end
    return "|cffff6666Off|r: " .. why .. (db.accent ~= "none" and (" (" .. what .. ")") or "")
end
