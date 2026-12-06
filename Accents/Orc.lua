-- Orc: blunt, with the odd word of Orcish. Heavy drops "the", "a" and "an".
local _, ns = ...

ns.Accent{
    key = "orc",
    title = "Orc",
    races = { "Orc", "MagharOrc" },
    light = {
        words = {
            ["hello"] = "Throm-Ka", ["hi"] = "Throm-Ka", ["greetings"] = "Throm-Ka",
            ["goodbye"] = "Lok'tar", ["bye"] = "Lok'tar", ["victory"] = "Lok'tar",
        },
    },
    heavy = {
        words = { ["the"] = "", ["a"] = "", ["an"] = "" },
    },
}
