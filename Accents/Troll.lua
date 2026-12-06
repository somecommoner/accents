-- Troll: the island lilt of the Darkspear.
local _, ns = ...

ns.Accent{
    key = "troll",
    title = "Troll",
    races = { "Troll", "ZandalariTroll" },
    light = {
        words = {
            ["you"] = "ya", ["your"] = "ya", ["you're"] = "ya", ["yourself"] = "yaself",
            ["the"] = "da", ["this"] = "dis", ["that"] = "dat", ["these"] = "dese", ["those"] = "dose",
            ["them"] = "dem", ["they"] = "dey", ["their"] = "dey", ["they're"] = "dey",
            ["there"] = "dere", ["then"] = "den", ["with"] = "wit",
            ["think"] = "tink", ["thing"] = "ting", ["things"] = "tings",
            ["nothing"] = "nuttin'", ["something"] = "someting", ["anything"] = "anyting",
            ["everything"] = "everyting",
            ["man"] = "mon", ["my"] = "me", ["yes"] = "yah", ["yeah"] = "yah",
        },
    },
    heavy = {
        words = {
            ["is"] = "be", ["are"] = "be", ["am"] = "be", ["i'm"] = "I be", ["it's"] = "it be",
            ["brother"] = "bruddah", ["mother"] = "mudda", ["father"] = "fadda", ["other"] = "udda",
            ["through"] = "troo", ["thanks"] = "tanks", ["thank"] = "tank",
        },
        phrases = { ["going to"] = "gonna" },
        ing = true,
    },
}
