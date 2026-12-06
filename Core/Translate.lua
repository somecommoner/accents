-- Accents: turns a chat line into the accent's version of it.
-- ns.Translate(text, chatType, accent, strength) -> text
--
-- Some parts are never changed. They're swapped for placeholders (\1n\2)
-- first and put back at the end: links, textures, colour codes, raid
-- markers, URLs, TRP3 tokens (%xt), ((OOC)) text, and in /say-like chat the
-- TRP3 emote parts (*waves* and <waves>). In /emote only the "quoted"
-- speech is changed. Lines that start with / (commands) or || (TRP3 NPC
-- speech) are left alone.

local _, ns = ...

local PROTECT_ALWAYS = {
    "|H.-|h.-|h",            -- links
    "|T.-|t", "|A.-|a", "|K.-|k", -- textures, atlases, protected names
    "|c%x%x%x%x%x%x%x%x", "|r", "|n",
    "%%x.[fl]?",             -- TRP3 tokens: %xt, %xtf, %xp ...
    "%a[%w+.-]*://%S+", "www%.%S+",
    "{.-}",                  -- raid markers: {star}, {rt1}
    "%(%(.-%)%)",            -- ((OOC))
    "%(%(.*$",               -- ((OOC with no end
}
local PROTECT_SPEECH = {
    "%*.-%*",                -- *emote*
    "<.->",                  -- <emote>
}

local function Protect(text, patterns, store)
    for _, pattern in ipairs(patterns) do
        text = text:gsub(pattern, function(found)
            store[#store + 1] = found
            return "\1" .. #store .. "\2"
        end)
    end
    return text
end

local function Restore(text, store)
    -- a kept part can hold an earlier one (a link inside ((OOC)))
    for _ = 1, 10 do
        local n
        text, n = text:gsub("\1(%d+)\2", function(i) return store[tonumber(i)] end)
        if n == 0 then
            break
        end
    end
    return text
end

-- Case ------------------------------------------------------------------

local function Cap(word)
    return (word:gsub("^(%A*)(%a)", function(before, letter) return before .. letter:upper() end))
end

-- Give out the case the player typed: you -> ye, You -> Ye, YOU -> YE.
local function MatchCase(typed, out)
    local letters = typed:gsub("%A", "")
    if #letters > 1 and letters:upper() == letters then
        return out:upper()
    end
    if typed:find("^%A*%u") then
        return Cap(out)
    end
    return out
end

-- Phrases -----------------------------------------------------------------

local function PhrasePattern(phrase)
    local pattern = phrase:gsub("%a", function(c) return "[" .. c:lower() .. c:upper() .. "]" end)
    pattern = pattern:gsub(" ", "%%s+")
    return "%f[%a]" .. pattern .. "%f[%A]"
end

local function CompiledPhrases(s)
    if not s.compiledPhrases then
        local list = {}
        for phrase, out in pairs(s.phrases) do
            list[#list + 1] = { phrase = phrase, pattern = PhrasePattern(phrase), out = out }
        end
        table.sort(list, function(a, b)
            if #a.phrase ~= #b.phrase then
                return #a.phrase > #b.phrase
            end
            return a.phrase < b.phrase
        end)
        s.compiledPhrases = list
    end
    return s.compiledPhrases
end

-- Words -------------------------------------------------------------------

-- morning -> mornin'; thing, king, bring stay (nothing before -ing has a vowel)
local function IngForm(lower)
    local stem = lower:match("^(.+)ing$")
    if stem and #stem >= 2 and stem:find("[aeiouy]") then
        return stem .. "in'"
    end
end

local function NewWord(s, lower)
    local out = s.words[lower]
    if out ~= nil then
        return out
    end
    local changed = false
    out = lower
    for _, rule in ipairs(s.rules) do
        local n
        out, n = out:gsub(rule[1], rule[2])
        changed = changed or n > 0
    end
    if s.ing then
        local ing = IngForm(out)
        if ing then
            out, changed = ing, true
        end
    end
    return changed and out or nil
end

-- One stretch of speech (no placeholders' insides).
-- Changes the words of text with s (an accent strength, or the typo list).
local function Words(text, s, store)
    text = text:gsub("\226\128\153", "'") -- ’ -> '
    for _, p in ipairs(CompiledPhrases(s)) do
        text = text:gsub(p.pattern, function(found)
            store[#store + 1] = MatchCase(found, p.out)
            return "\1" .. #store .. "\2"
        end)
    end
    local capNext, dropped = false, false
    text = text:gsub("%a[%a']*", function(word)
        local core, tail = word:match("^(.-)('*)$")
        local lower = core:lower()
        local out = NewWord(s, lower)
        -- something's -> somethin's, what's -> whit's (unless the word list has it)
        if out == nil and lower:find("'s$") then
            local base = NewWord(s, lower:sub(1, -3))
            if base and base ~= "" then
                out = base:gsub("'$", "") .. "'s" -- somethin' + 's -> somethin's
            end
        end
        if out == "" then
            -- a dropped word passes its capital letter on: "The axe" -> "Axe"
            capNext = capNext or core:find("^%u") ~= nil
            dropped = true
            return ""
        end
        if out == nil then
            out = word
        else
            out = MatchCase(core, out) .. tail
        end
        if capNext then
            capNext = false
            out = Cap(out)
        end
        return out
    end)
    if dropped then
        text = text:gsub("  +", " "):gsub("^ +", ""):gsub(" +([,%.!%?;:])", "%1")
    end
    return text
end

-- One stretch of speech, without its *emote* and <emote> parts.
local function Speech(text, s, store)
    return Words(Protect(text, PROTECT_SPEECH, store), s, store)
end

local function Quotes(text, s, store)
    text = text:gsub("\226\128\156(.-)\226\128\157", function(inside) -- “ ”
        return "\226\128\156" .. Speech(inside, s, store) .. "\226\128\157"
    end)
    if not text:find('"', 1, true) then
        return text
    end
    -- every other piece between " marks is speech; an unclosed quote runs to the end
    local parts = {}
    for part in (text .. '"'):gmatch('(.-)"') do
        parts[#parts + 1] = (#parts % 2 == 1) and Speech(part, s, store) or part
    end
    return table.concat(parts, '"')
end

function ns.Translate(text, chatType, accent, strength)
    if type(text) ~= "string" or text == "" or not accent then
        return text
    end
    if text:find("^%s*/") or text:find("^%s*||") then
        return text
    end
    local s = accent[strength] or accent.light
    local store = {}
    text = Protect(text, PROTECT_ALWAYS, store)
    if chatType == "EMOTE" then
        text = Quotes(text, s, store)
    else
        text = Speech(text, s, store)
    end
    return Restore(text, store)
end

-- Typos -------------------------------------------------------------------
-- ns.Tidy(text) fixes common typos (Lists/Typos.lua) in the whole line,
-- ((OOC)) and emotes included. Links, tokens, URLs, raid markers and
-- abbreviations like i.e. are left alone.

local PROTECT_TIDY = {
    "|H.-|h.-|h", "|T.-|t", "|A.-|a", "|K.-|k", "|c%x%x%x%x%x%x%x%x", "|r", "|n",
    "%%x.[fl]?",
    "%a[%w+.-]*://%S+", "www%.%S+",
    "{.-}",
    "%f[%a]%a%.%a%.",        -- i.e., e.g.
}

local typos
function ns.Tidy(text)
    if type(text) ~= "string" or text == "" or not ns.TYPOS then
        return text
    end
    if text:find("^%s*/") or text:find("^%s*||") then
        return text
    end
    typos = typos or { words = ns.TYPOS, phrases = ns.TYPO_PHRASES or {}, rules = {}, ing = false }
    local store = {}
    return Restore(Words(Protect(text, PROTECT_TIDY, store), typos, store), store)
end
