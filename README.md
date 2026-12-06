# Accents

Gives your character's speech an accent for their race while you roleplay. Type normally; what goes out is in your character's voice.

> You don't know what you're doing, little friend.
>
> Ye dinnae know what ye're doing, wee friend. *(Dwarf)*

For WoW Forever. Works with Total RP 3: by default the accent is only on while TRP3 says you're **In Character**, so it switches off when you go OOC and back on when you go IC. Without TRP3 it's simply on.

## Settings

Options > AddOns > Accents, or `/accents`. Everything is per character:

- **On or off** for this character.
- **Only while In Character (TRP3).** On by default.
- **Accent.** Each character starts on their race's accent; pick any other, or None.
- **Strength.** Light (easy to read) or Heavy (more words changed).
- **Which chat it changes.** Say, Yell and Emote are on by default. Party, Raid, Guild and Whispers can be turned on.
- **Try it.** Type a line and see what it would become. Nothing is sent.

Slash commands: `/accents on`, `/accents off`, `/accents light`, `/accents heavy`, `/accents dwarf` (or any accent, or `none`), `/accents test <text>`, `/accents status`, `/accents help`.

## What's never changed

- ((OOC)) text, and `((` to the end of the line.
- TRP3 emote parts in speech: `*waves*` and `<waves>`.
- In /emote, everything except the "quoted" speech.
- Links, raid markers like `{star}`, web addresses, and TRP3 tokens like `%xt`.
- Slash commands, and lines starting with `||` (TRP3 NPC speech).
- Your chat history: pressing up-arrow gives back what you typed.

When the game locks chat down (some instance combat), lines go out unchanged.

## Accents

| Accent | Starts on | Light | Heavy adds |
| --- | --- | --- | --- |
| Dwarf | Dwarf, Dark Iron | ye, yer, aye, nae, dinnae, cannae, wee, auld, aboot, lad, lass, gonnae, mornin' | th', tae, wi', an', ken, guid, verra |
| Troll | Troll, Zandalari | ya, da, dis, dat, dem, wit, tink, mon, mornin' | be (for is/are/am), mudda, bruddah |
| Gnome | Gnome, Mechagnome | indeed, marvellous, nifty, terribly | doohickey, conundrum, recalibrate |
| Goblin | Goblin | ya, yer, pal, moolah, ain't, 'cause, gonna, wanna, mornin' | da, dis, dat, wha' |
| Orc | Orc, Mag'har | Throm-Ka (hello), Lok'tar (goodbye) | drops "the", "a" and "an" |
| Tauren | Tauren, Highmountain | no shortened words: do not, I am, it is | greetings, Earth Mother guide you |
| Draenei | Draenei, Lightforged | no shortened words | th → z, w → v (ze, zis, vat, ve) |
| Worgen | Worgen | good day, indeed, rather, splendid, cheers, mornin' | drops the h ('ello, 'ave, 'im), nuffin' |

Humans, night elves, blood elves, undead and others start on None; pick any accent for them.

## Adding or changing an accent

Each accent is one file in `Accents/`. See `Core/Core.lua` for the format: `words` (one word to another, `""` drops it), `phrases` (several words, run first), `rules` (patterns run on every other word) and `ing` (morning → mornin'). Add a new file to `Accents.toc`. The typed word's case is kept: you → ye, You → Ye, YOU → YE.

## Design rules

1. One file per accent, in `Accents/`. Accent files hold only word lists; the logic is in `Core/`.
2. Anything that isn't the character speaking is left alone (see above).
3. Settings are per character.

## Release

Every push to main that changes a `.lua` or `.toc` publishes a GitHub release (`Accents-x.y.z-forever.zip` and `release.json`, flavour forever), so WowUp can install it from https://github.com/somecommoner/accents.

Bundled: LibStub (public domain) and LibChatFilter (Apache 2.0, from Total RP 3; see `Libs/LibChatFilter/LICENSE`).
