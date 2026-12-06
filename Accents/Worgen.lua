-- Worgen: Gilnean manners. Heavy drops the h, street-side.
local _, ns = ...

ns.Accent{
    key = "worgen",
    title = "Worgen",
    races = { "Worgen" },
    light = {
        ing = true,
        words = {
            ["hello"] = "good day", ["hi"] = "good day", ["bye"] = "good day", ["goodbye"] = "good day",
            ["yes"] = "indeed", ["yeah"] = "indeed", ["very"] = "rather",
            ["ok"] = "very well", ["okay"] = "very well",
            ["great"] = "splendid", ["awesome"] = "splendid", ["cool"] = "splendid",
            ["mom"] = "mum", ["mommy"] = "mummy", ["thanks"] = "cheers",
        },
    },
    heavy = {
        words = {
            ["have"] = "'ave", ["has"] = "'as", ["had"] = "'ad", ["him"] = "'im", ["his"] = "'is",
            ["her"] = "'er", ["here"] = "'ere", ["he"] = "'e", ["help"] = "'elp", ["home"] = "'ome",
            ["house"] = "'ouse", ["hello"] = "'ello",
            ["nothing"] = "nuffin'", ["something"] = "somefin'",
            ["isn't"] = "ain't", ["aren't"] = "ain't", ["my"] = "me",
        },
    },
}
