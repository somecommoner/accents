# Accents

Gives your character's speech an accent for their race while you roleplay, for WoW Forever's eight races. Type normally; what goes out is in your character's voice.

> You don't know what you're doing, little friend.
>
> Ye dinnae know what ye're doin', wee friend. *(Dwarf)*

For WoW Forever. Works with Total RP 3: by default the accent is only on while TRP3 says you're **In Character**, so it switches off when you go OOC and back on when you go IC. Without TRP3 it's simply on.

## Settings

Options > AddOns > Accents, or `/accents`. Everything is per character:

- **On or off** for this character.
- **Only while In Character (TRP3).** On by default.
- **Accent.** Each character starts on their race's accent; pick any other, or None.
- **Strength.** Light (easy to read) or Heavy (more words changed).
- **Which chat it changes.** Say, Yell and Emote are on by default. Party, Raid, Guild and Whispers can be turned on.
- **Fix common typos.** On by default; see below.
- **Try it.** Type a line and see what it would become. Nothing is sent.

Slash commands: `/accents on`, `/accents off`, `/accents light`, `/accents heavy`, `/accents dwarf` (or any accent, or `none`), `/accents typos on|off`, `/accents test <text>`, `/accents status`, `/accents help`.

## Typo fixing

Common typos are fixed in everything you send, in any chat, IC or OOC, before any accent: teh → the, dont → don't, i → I, recieve → receive, alot → a lot, could of → could have. It only fixes words that are never right as typed, so real words are left alone (its, were, ill, lets, cant, wont, defiantly), and NZ/British spellings are never changed (colour, realise). With it on, "dont" also gets the accent ("dinnae"). Switch it off on the settings page or with `/accents typos off`. The list is in `Lists/Typos.lua`.

## What's never changed

- ((OOC)) text, and `((` to the end of the line.
- TRP3 emote parts in speech: `*waves*` and `<waves>`.
- In /emote, everything except the "quoted" speech.
- Links, raid markers like `{star}`, web addresses, and TRP3 tokens like `%xt`.
- Slash commands, and lines starting with `||` (TRP3 NPC speech).
- Your chat history: pressing up-arrow gives back what you typed.

When the game locks chat down (some instance combat), lines go out unchanged.

## Accents

Every WoW Forever race has its own. Light is easy to read; Heavy changes more.

| Accent | Light | Heavy adds |
| --- | --- | --- |
| Human | Plain Stormwind speech: modern slang smoothed out (gonna → going to, okay → very well, yeah → aye, guys → friends) | well met, farewell, perhaps, truly, ere |
| Dwarf | ye, yer, aye, well met (hello), hail (hi), how're ye (hey), nae bother (you're welcome, no worries), much obliged (thanks a lot), o' course, 'scuse me, nae, dinnae, cannae, wee, auld, aboot, lad, lass, gonnae, mornin' | th', tae, wi', an', ken, guid, verra |
| Night Elf | No shortened words (I am, it is), Ishnu-alah (hello), Elune-adore (goodbye) | indeed, perhaps, swiftly, an age |
| Gnome | indeed, marvellous, nifty, terribly | doohickey, conundrum, recalibrate |
| Orc | Throm-Ka (hello), Lok'tar (goodbye) | drops "the", "a" and "an" |
| Undead | greetings, Dark Lady watch over you (goodbye) | the living, delightful, charming |
| Tauren | No shortened words, greetings, Earth Mother guide you (goodbye) | it is so, perhaps, truly |
| Troll | ya, da, dis, dat, dem, wit, tink, mon, mornin' | be (for is/are/am), mudda, bruddah |

Each character starts on their race's accent.

## Adding or changing an accent

Each accent is one file in `Accents/`; lists more than one uses (no shortened words) are in `Accents/Shared.lua`. See `Core/Core.lua` for the format: `words` (one word to another, `""` drops it), `phrases` (several words, run first), `rules` (patterns run on every other word) and `ing` (morning → mornin'). Add a new file to `Accents.toc`. The typed word's case is kept: you → ye, You → Ye, YOU → YE.

## Design rules

1. WoW Forever only: one accent per Forever race (Human, Dwarf, Night Elf, Gnome, Orc, Undead, Tauren, Troll).
2. One file per accent, in `Accents/`. Accent files hold only word lists; the logic is in `Core/`.
3. Anything that isn't the character speaking is left alone (see above).
4. Settings are per character.

## Release

Every push to main that changes a `.lua` or `.toc` publishes a GitHub release (`Accents-x.y.z-forever.zip` and `release.json`, flavour forever), so WowUp can install it from https://github.com/somecommoner/accents.

Bundled: LibStub (public domain) and LibChatFilter (Apache 2.0, from Total RP 3; see `Libs/LibChatFilter/LICENSE`).
