-- Human: plain Stormwind common speech with an old-world courtesy.
-- Light only smooths out modern slang; heavy adds the "well met" manners.
local _, ns = ...

ns.Accent{
    key = "human",
    title = "Human",
    races = { "Human" },
    light = {
        words = {
            ["gonna"] = "going to", ["wanna"] = "want to", ["gotta"] = "have to",
            ["dunno"] = "don't know", ["kinda"] = "somewhat", ["sorta"] = "somewhat",
            ["ok"] = "very well", ["okay"] = "very well", ["yeah"] = "aye", ["yep"] = "aye",
            ["guy"] = "fellow", ["guys"] = "friends",
        },
    },
    heavy = {
        words = {
            ["hello"] = "well met", ["hi"] = "well met", ["hey"] = "hail",
            ["goodbye"] = "farewell", ["bye"] = "farewell",
            ["thanks"] = "my thanks", ["maybe"] = "perhaps", ["really"] = "truly",
            ["very"] = "most", ["before"] = "ere", ["yes"] = "aye",
        },
        phrases = { ["thank you"] = "my thanks" },
    },
}
