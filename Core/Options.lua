-- Accents: the settings page (Options > AddOns > Accents, or /accents).
-- Everything on it is for the character you're logged in on.

local _, ns = ...

local panel, category
local refreshers = {}

local function Refresh()
    if not panel then
        return
    end
    for _, fn in ipairs(refreshers) do
        fn()
    end
end
ns.RefreshOptions = Refresh

local function Text(parent, font, text)
    local fs = parent:CreateFontString(nil, "ARTWORK", font or "GameFontHighlightSmall")
    fs:SetJustifyH("LEFT")
    if text then
        fs:SetText(text)
    end
    return fs
end

local function Check(parent, label, get, set)
    local check = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
    check:SetSize(26, 26)
    local text = Text(check, "GameFontHighlight", label)
    text:SetPoint("LEFT", check, "RIGHT", 2, 0)
    check:SetScript("OnClick", function(self)
        set(self:GetChecked() and true or false)
        Refresh()
    end)
    refreshers[#refreshers + 1] = function() check:SetChecked(get()) end
    return check
end

-- A drop-down, or a button that opens the same list on a client without
-- the drop-down template. options = { { value, label }, ... }
local function Picker(parent, width, options, get, set)
    local function Label()
        for _, o in ipairs(options()) do
            if o[1] == get() then
                return o[2]
            end
        end
        return ""
    end
    local function Fill(root)
        for _, o in ipairs(options()) do
            root:CreateRadio(o[2], function() return get() == o[1] end, function()
                set(o[1])
                Refresh()
            end)
        end
    end
    local ok, dropdown = pcall(CreateFrame, "DropdownButton", nil, parent, "WowStyle1DropdownTemplate")
    if ok and dropdown and dropdown.SetupMenu then
        dropdown:SetWidth(width)
        dropdown:SetupMenu(function(_, root) Fill(root) end)
        refreshers[#refreshers + 1] = function() dropdown:GenerateMenu() end
        return dropdown
    end
    local button = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    button:SetSize(width, 22)
    button:SetScript("OnClick", function(self)
        MenuUtil.CreateContextMenu(self, function(_, root) Fill(root) end)
    end)
    refreshers[#refreshers + 1] = function() button:SetText(Label()) end
    return button
end

local function AccentOptions()
    local list = { { "none", "None" } }
    for _, accent in ipairs(ns.accents) do
        list[#list + 1] = { accent.key, accent.title }
    end
    return list
end

local STRENGTHS = { { "light", "Light" }, { "heavy", "Heavy" } }

local function Build()
    panel = CreateFrame("Frame")
    panel.name = "Accents"
    local db = ns.DB

    local head = Text(panel, "GameFontNormalLarge", "Accents")
    head:SetPoint("TOPLEFT", 16, -16)
    local sub = Text(panel, "GameFontHighlightSmall",
        "Gives what you say an accent. These settings are for this character only. "
        .. "((OOC)) text, *emotes*, <emotes>, links and TRP3 tokens like %xt are never changed. "
        .. "In /emote only the \"quoted\" speech is changed.")
    sub:SetPoint("TOPLEFT", head, "BOTTOMLEFT", 0, -8)
    sub:SetPoint("RIGHT", panel, "RIGHT", -16, 0)

    local status = Text(panel, "GameFontHighlight")
    status:SetPoint("TOPLEFT", sub, "BOTTOMLEFT", 0, -12)
    refreshers[#refreshers + 1] = function() status:SetText(ns.StatusText()) end

    local enabled = Check(panel, "Use an accent on this character",
        function() return db().enabled end, function(v) db().enabled = v end)
    enabled:SetPoint("TOPLEFT", status, "BOTTOMLEFT", -4, -10)

    local onlyIC = Check(panel, "Only while I'm In Character (TRP3)",
        function() return db().onlyIC end, function(v) db().onlyIC = v; ns.SayStatus() end)
    onlyIC:SetPoint("TOPLEFT", enabled, "BOTTOMLEFT", 0, -2)
    local noTRP3 = Text(panel, "GameFontDisableSmall", "TRP3 isn't loaded, so this is always on.")
    noTRP3:SetPoint("LEFT", onlyIC, "RIGHT", 240, 0)
    refreshers[#refreshers + 1] = function() noTRP3:SetShown(not ns.HasTRP3()) end

    local tidy = Check(panel, "Fix common typos (teh, dont, recieve) in any chat, IC or OOC",
        function() return db().tidy end, function(v) db().tidy = v end)
    tidy:SetPoint("TOPLEFT", onlyIC, "BOTTOMLEFT", 0, -2)

    local accentLabel = Text(panel, "GameFontNormal", "Accent")
    accentLabel:SetPoint("TOPLEFT", tidy, "BOTTOMLEFT", 4, -16)
    accentLabel:SetWidth(80)
    local accent = Picker(panel, 160, AccentOptions,
        function() return db().accent end, function(v) db().accent = v end)
    accent:SetPoint("LEFT", accentLabel, "RIGHT", 8, 0)

    local strength = Picker(panel, 110, function() return STRENGTHS end,
        function() return db().strength end, function(v) db().strength = v end)
    strength:SetPoint("LEFT", accent, "RIGHT", 12, 0)

    local raceNote = Text(panel, "GameFontDisableSmall")
    raceNote:SetPoint("TOPLEFT", accentLabel, "BOTTOMLEFT", 0, -10)
    refreshers[#refreshers + 1] = function()
        local race = UnitRace("player") or "?"
        raceNote:SetText(race .. "s start on: " .. ns.AccentTitle(ns.RaceAccent()))
    end

    local chanHead = Text(panel, "GameFontNormal", "Change my speech in")
    chanHead:SetPoint("TOPLEFT", raceNote, "BOTTOMLEFT", 0, -16)
    -- two columns: the first four, then the rest
    local above, lastLeft
    for i, ch in ipairs(ns.CHANNELS) do
        local check = Check(panel, ch.title,
            function() return db().channels[ch.key] and true or false end,
            function(v) db().channels[ch.key] = v or nil end)
        if i == 1 then
            check:SetPoint("TOPLEFT", chanHead, "BOTTOMLEFT", -4, -6)
        elseif i == 5 then
            check:SetPoint("TOPLEFT", chanHead, "BOTTOMLEFT", 300, -6)
        else
            check:SetPoint("TOPLEFT", above, "BOTTOMLEFT", 0, -2)
        end
        above = check
        if i == 4 then
            lastLeft = check
        end
    end

    local tryHead = Text(panel, "GameFontNormal", "Try it (nothing is sent; shows the accent even when OOC)")
    tryHead:SetPoint("TOPLEFT", lastLeft, "BOTTOMLEFT", 4, -18)
    local input = CreateFrame("EditBox", nil, panel, "InputBoxTemplate")
    input:SetSize(460, 22)
    input:SetAutoFocus(false)
    input:SetPoint("TOPLEFT", tryHead, "BOTTOMLEFT", 6, -6)
    input:SetText("Hello there, little friend. You dont know what you're doing, do you?")
    input:SetCursorPosition(0)
    local output = Text(panel, "GameFontHighlight")
    output:SetPoint("TOPLEFT", input, "BOTTOMLEFT", -6, -8)
    output:SetPoint("RIGHT", panel, "RIGHT", -16, 0)
    local function Preview()
        output:SetText(ns.Process(input:GetText(), "SAY", true))
    end
    input:SetScript("OnTextChanged", Preview)
    input:SetScript("OnEscapePressed", input.ClearFocus)
    input:SetScript("OnEnterPressed", input.ClearFocus)
    refreshers[#refreshers + 1] = Preview

    panel:SetScript("OnShow", Refresh)
    return panel
end

local function Register()
    Build()
    if Settings and Settings.RegisterCanvasLayoutCategory then
        category = Settings.RegisterCanvasLayoutCategory(panel, "Accents")
        Settings.RegisterAddOnCategory(category)
    elseif InterfaceOptions_AddCategory then
        InterfaceOptions_AddCategory(panel)
    end
    Refresh()
end

function ns.OpenOptions()
    if category and Settings and Settings.OpenToCategory then
        Settings.OpenToCategory(category.GetID and category:GetID() or category.ID)
    elseif panel and InterfaceOptionsFrame_OpenToCategory then
        InterfaceOptionsFrame_OpenToCategory(panel)
        InterfaceOptionsFrame_OpenToCategory(panel)
    end
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function()
    local ok, err = pcall(Register)
    if not ok then
        ns.Print("the settings page could not be made (" .. tostring(err) .. "). /accents help still works.")
    end
end)
