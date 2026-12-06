-- Accents: changes what you send, through LibChatFilter (TRP3 ships it; we
-- carry a copy for when TRP3 isn't loaded, and LibStub keeps only one).
-- The library changes the chat box text just before it's sent and puts
-- your own typing back for chat history (up-arrow). It does nothing while
-- chat is locked down (some instance combat), so lines go out unchanged then.
-- Also: the IC/OOC note from TRP3, the first-login note and /accents.

local _, ns = ...

-- chat box type -> settings channel
local CHANNEL_OF = {
    SAY = "SAY", YELL = "YELL", EMOTE = "EMOTE",
    PARTY = "PARTY", PARTY_LEADER = "PARTY", INSTANCE_CHAT = "PARTY", INSTANCE_CHAT_LEADER = "PARTY",
    RAID = "RAID", RAID_LEADER = "RAID", RAID_WARNING = "RAID",
    GUILD = "GUILD", OFFICER = "GUILD",
    WHISPER = "WHISPER", BN_WHISPER = "WHISPER",
}

local function Mutate(text, context)
    local channel = CHANNEL_OF[context and context.chatType or "SAY"]
    if not channel or not ns.DB().channels[channel] then
        return text
    end
    if not ns.IsActive() then
        return text
    end
    local accent, strength = ns.Current()
    local ok, out = pcall(ns.Translate, text, channel, accent, strength)
    if ok and type(out) == "string" and out ~= "" then
        -- chat lines can't be longer than 255 bytes
        if #out > 255 then
            return text
        end
        return out
    end
    return text
end

local lib = LibStub and LibStub("LibChatFilter", true)
if lib and lib.RegisterTransform then
    lib.RegisterTransform(Mutate)
else
    ns.Print("LibChatFilter is missing, so nothing will be changed.")
end

-- IC/OOC note and first login ---------------------------------------------

local lastSaid
local function SayStatus(force)
    local db = ns.DB()
    if db.accent == "none" or not db.enabled then
        return
    end
    local text = ns.StatusText()
    if force or text ~= lastSaid then
        lastSaid = text
        ns.Print(text)
    end
end
ns.SayStatus = SayStatus

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
    local db = ns.DB()
    if not db.greeted then
        db.greeted = true
        if db.accent ~= "none" then
            ns.Print(ns.AccentTitle(db.accent) .. " accent is on for this character"
                .. (ns.HasTRP3() and " while you're IC in TRP3" or "") .. ". /accents to change it.")
        else
            ns.Print("no accent for this character's race. /accents to pick one.")
        end
    end
    if ns.HasTRP3() and TRP3_API and TRP3_API.RegisterCallback and TRP3_Addon then
        pcall(TRP3_API.RegisterCallback, TRP3_Addon, "ROLEPLAY_STATUS_CHANGED", function()
            if ns.DB().onlyIC then
                SayStatus()
            end
            if ns.RefreshOptions then
                ns.RefreshOptions()
            end
        end)
    end
end)

-- /accents ------------------------------------------------------------------

local HELP = {
    "/accents - open the settings",
    "/accents on or off - switch it for this character",
    "/accents <accent> - pick one: %s, none",
    "/accents light or heavy - how strong",
    "/accents test <text> - show what <text> would turn into",
    "/accents status",
}

local function Keys()
    local keys = {}
    for _, accent in ipairs(ns.accents) do
        keys[#keys + 1] = accent.key
    end
    return table.concat(keys, ", ")
end

SLASH_ACCENTS1 = "/accents"
SlashCmdList.ACCENTS = function(msg)
    msg = (msg or ""):gsub("^%s+", ""):gsub("%s+$", "")
    local cmd, rest = msg:match("^(%S*)%s*(.-)$")
    cmd = (cmd or ""):lower()
    local db = ns.DB()
    if cmd == "" then
        if ns.OpenOptions then
            ns.OpenOptions()
        end
    elseif cmd == "on" or cmd == "off" then
        db.enabled = cmd == "on"
        SayStatus(true)
    elseif cmd == "light" or cmd == "heavy" then
        db.strength = cmd
        SayStatus(true)
    elseif cmd == "none" or ns.accentByKey[cmd] then
        db.accent = cmd
        SayStatus(true)
        if cmd == "none" then
            ns.Print("no accent.")
        end
    elseif cmd == "test" then
        local accent, strength = ns.Current()
        if not accent then
            ns.Print("no accent picked.")
        else
            ns.Print(ns.Translate(rest, "SAY", accent, strength))
        end
    elseif cmd == "status" then
        SayStatus(true)
    else
        for _, line in ipairs(HELP) do
            ns.Print(line:format(Keys()))
        end
    end
    if ns.RefreshOptions then
        ns.RefreshOptions()
    end
end
