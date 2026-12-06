-- Night Elf: ancient and formal, with Darnassian blessings.
-- Ishnu-alah: good fortune to you (hello). Elune-adore: Elune be with you (goodbye).
local _, ns = ...

ns.Accent{
    key = "nightelf",
    title = "Night Elf",
    races = { "NightElf" },
    light = {
        words = ns.Words(ns.FORMAL_WORDS, {
            ["hello"] = "Ishnu-alah", ["hi"] = "Ishnu-alah", ["hey"] = "Ishnu-alah",
            ["greetings"] = "Ishnu-alah",
            ["goodbye"] = "Elune-adore", ["bye"] = "Elune-adore", ["farewell"] = "Elune-adore",
        }),
        phrases = ns.FORMAL_PHRASES,
    },
    heavy = {
        words = {
            ["yes"] = "indeed", ["yeah"] = "indeed", ["maybe"] = "perhaps",
            ["really"] = "truly", ["very"] = "most", ["okay"] = "it is well", ["ok"] = "it is well",
            ["thanks"] = "my thanks", ["quickly"] = "swiftly", ["soon"] = "ere long",
        },
        phrases = {
            ["thank you"] = "you have my thanks", ["a long time"] = "an age",
        },
    },
}
