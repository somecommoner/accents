-- Dwarf: a Scots-style burr, as most dwarf RP is played.
local _, ns = ...

ns.Accent{
    key = "dwarf",
    title = "Dwarf",
    races = { "Dwarf" },
    light = {
        ing = true,
        words = {
            ["you"] = "ye", ["your"] = "yer", ["yours"] = "yers",
            ["yourself"] = "yerself", ["yourselves"] = "yerselves",
            ["you're"] = "ye're", ["you've"] = "ye've", ["you'll"] = "ye'll", ["you'd"] = "ye'd",
            ["my"] = "me", ["myself"] = "meself",
            ["yes"] = "aye", ["yeah"] = "aye", ["yep"] = "aye",
            ["hey"] = "how're ye", ["hello"] = "well met", ["hi"] = "hail",
            ["no"] = "nae", ["not"] = "nae", ["nope"] = "nae",
            ["don't"] = "dinnae", ["doesn't"] = "disnae", ["didn't"] = "didnae",
            ["can't"] = "cannae", ["cannot"] = "cannae", ["couldn't"] = "couldnae",
            ["won't"] = "willnae", ["wouldn't"] = "wouldnae", ["shouldn't"] = "shouldnae",
            ["isn't"] = "isnae", ["wasn't"] = "wasnae", ["aren't"] = "arenae", ["weren't"] = "werenae",
            ["haven't"] = "havenae", ["hasn't"] = "hasnae", ["hadn't"] = "hadnae", ["mustn't"] = "mustnae",
            ["little"] = "wee", ["small"] = "wee", ["tiny"] = "wee",
            ["old"] = "auld", ["about"] = "aboot", ["out"] = "oot", ["house"] = "hoose",
            ["down"] = "doon", ["around"] = "aroond", ["now"] = "noo",
            ["from"] = "frae", ["before"] = "afore",
            ["boy"] = "lad", ["boys"] = "lads", ["girl"] = "lass", ["girls"] = "lasses",
            ["child"] = "bairn", ["children"] = "bairns", ["kid"] = "bairn", ["kids"] = "bairns",
            ["nothing"] = "nothin'", ["something"] = "somethin'",
            ["anything"] = "anythin'", ["everything"] = "everythin'",
        },
        phrases = {
            ["going to"] = "gonnae", ["want to"] = "wantae", ["got to"] = "gottae",
            ["hey there"] = "how're ye", ["hello there"] = "well met", ["hi there"] = "hail",
            ["you're welcome"] = "nae bother", ["your welcome"] = "nae bother",
            ["no problem"] = "nae bother", ["no worries"] = "nae bother",
            ["thanks a lot"] = "much obliged", ["thank you so much"] = "much obliged",
            ["thanks so much"] = "much obliged", ["thank you very much"] = "much obliged",
            ["thanks very much"] = "much obliged", ["thanks heaps"] = "much obliged",
            ["of course"] = "o' course", ["excuse me"] = "'scuse me",
        },
    },
    heavy = {
        words = {
            ["the"] = "th'", ["to"] = "tae", ["of"] = "o'", ["and"] = "an'", ["with"] = "wi'",
            ["all"] = "a'", ["into"] = "intae", ["onto"] = "ontae", ["do"] = "dae",
            ["know"] = "ken", ["knew"] = "kent", ["good"] = "guid", ["right"] = "richt",
            ["night"] = "nicht", ["own"] = "ain", ["what"] = "whit", ["very"] = "verra",
            ["never"] = "ne'er", ["over"] = "o'er", ["ever"] = "e'er", ["how"] = "hoo",
            ["head"] = "heid", ["dead"] = "deid", ["home"] = "hame", ["stone"] = "stane",
        },
    },
}
