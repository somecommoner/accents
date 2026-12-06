-- Goblin: fast-talking street trader.
local _, ns = ...

ns.Accent{
    key = "goblin",
    title = "Goblin",
    races = { "Goblin" },
    light = {
        words = {
            ["you"] = "ya", ["your"] = "yer", ["you're"] = "yer",
            ["friend"] = "pal", ["buddy"] = "pal", ["money"] = "moolah",
            ["isn't"] = "ain't", ["aren't"] = "ain't",
            ["because"] = "'cause", ["about"] = "'bout", ["them"] = "'em",
            ["nothing"] = "nothin'", ["something"] = "somethin'",
            ["okay"] = "'kay",
        },
        phrases = {
            ["going to"] = "gonna", ["want to"] = "wanna", ["got to"] = "gotta",
            ["kind of"] = "kinda", ["am not"] = "ain't",
        },
    },
    heavy = {
        words = {
            ["the"] = "da", ["this"] = "dis", ["that"] = "dat", ["these"] = "dese", ["those"] = "dose",
            ["them"] = "dem", ["what"] = "wha'", ["hello"] = "hey", ["listen"] = "lissen",
        },
        ing = true,
    },
}
