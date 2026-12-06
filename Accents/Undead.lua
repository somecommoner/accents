-- Undead (Forsaken): dry and grim. Farewell is "Dark Lady watch over you".
-- Heavy adds the sneer: the living, delightful, charming.
local _, ns = ...

ns.Accent{
    key = "undead",
    title = "Undead",
    races = { "Scourge" },
    light = {
        words = {
            ["hello"] = "greetings", ["hi"] = "greetings", ["hey"] = "greetings",
        },
        phrases = {
            ["goodbye"] = "Dark Lady watch over you", ["bye"] = "Dark Lady watch over you",
        },
    },
    heavy = {
        words = {
            ["people"] = "the living", ["everyone"] = "all of you",
            ["great"] = "delightful", ["awesome"] = "delightful", ["cool"] = "delightful",
            ["nice"] = "charming", ["cute"] = "charming",
        },
    },
}
