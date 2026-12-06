-- Draenei: the eastern-European lilt of the Exodar. Heavy turns th to z and w to v.
local _, ns = ...

ns.Accent{
    key = "draenei",
    title = "Draenei",
    races = { "Draenei", "LightforgedDraenei" },
    light = { words = ns.FORMAL_WORDS },
    heavy = {
        rules = { { "^th", "z" }, { "^wh", "v" }, { "^w", "v" } },
    },
}
