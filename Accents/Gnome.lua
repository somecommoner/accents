-- Gnome: quick, clever and fond of a big word.
local _, ns = ...

ns.Accent{
    key = "gnome",
    title = "Gnome",
    races = { "Gnome", "Mechagnome" },
    light = {
        words = {
            ["yes"] = "indeed", ["yeah"] = "indeed",
            ["great"] = "marvellous", ["awesome"] = "marvellous", ["cool"] = "nifty",
            ["very"] = "terribly", ["broken"] = "malfunctioning", ["wow"] = "great gears",
        },
    },
    heavy = {
        words = {
            ["thing"] = "doohickey", ["things"] = "doohickeys", ["stuff"] = "gizmos",
            ["think"] = "calculate", ["thinks"] = "calculates",
            ["bad"] = "suboptimal", ["problem"] = "conundrum", ["problems"] = "conundrums",
            ["fix"] = "recalibrate", ["idea"] = "hypothesis",
        },
    },
}
