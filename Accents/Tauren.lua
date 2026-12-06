-- Tauren: slow and careful, no shortened words, the Earth Mother in their farewells.
local _, ns = ...

ns.Accent{
    key = "tauren",
    title = "Tauren",
    races = { "Tauren" },
    light = {
        words = ns.Words(ns.FORMAL_WORDS, {
            ["hello"] = "greetings", ["hi"] = "greetings", ["hey"] = "greetings",
        }),
        phrases = ns.Words(ns.FORMAL_PHRASES, {
            ["goodbye"] = "Earth Mother guide you", ["bye"] = "Earth Mother guide you",
        }),
    },
    heavy = {
        words = {
            ["thanks"] = "my thanks", ["okay"] = "it is well", ["ok"] = "it is well",
            ["yes"] = "it is so", ["yeah"] = "it is so",
            ["really"] = "truly", ["maybe"] = "perhaps",
        },
        phrases = { ["thank you"] = "you have my thanks" },
    },
}
