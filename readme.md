# Zenith Typer

    Welcome to Zenith Typer, a typing adaptation of Zenith Clicker!
    Type the displayed English words and Zenith/TETR.IO quest names, then press SPACE to commit and scale the tower.
    Use BACKSPACE to fix typos (Ctrl+Backspace clears the buffer). Toggle optional Chinese word meanings in CONF or with F9. All 9 upright and reversed mods are implemented and work together cleanly when all enabled.
    A compact virtual keyboard appears in the card section during play, styled after the original game.

> Based on **[Zenith Clicker](https://github.com/muderstar/ZenithClicker)** by **MrZ**.
> Almost all art and sounds are from [TETR.IO](https://tetr.io), a modern yet familiar online stacker game by osk with amazing graphics and music.
> Chinese font: **Source Han Sans CN** (Adobe/Google, SIL OFL 1.1). Chinese dictionary: **[ECDICT](https://github.com/skywind3000/ECDICT)** (skywind3000, MIT License).

Powered by LÖVE & Zenitha & Lua.

## Credits

Original **Zenith Clicker** & assets:  
**MrZ**: Programming, game design, general development  
**CreepercraftYT**: Mod Icons & Card Art  
**DJ Asriel**: Background reconstruction  
**Flowerling & MattMayuga**: Text Revision  
**FMichael, Spritzy Sheep & Obsidian**: Additional text writing  
**Dr Ocelot**: Audio & music  
**petrtech & Ronezkj15**: Extra music  
**osk**: Founder & lead producer of TETR.IO  
**Garbo**: Game & world designer of TETR.IO  
**Frutigеr**: Font designer (D-Din-Pro)  
**Mooniak**: Font designer (AbhayaLibre)  
**Lorc, Delapouite & Quoting**: Some achievement icons (on https://game-icons.net, CC BY 3.0)

## Community

[Official Discord Server](https://discord.gg/thqhzSn72j)

[Thread in TETR.IO Discord Server](https://discord.com/channels/673303546107658242/1345623182513541174)

## How to Play

After you start the game, three English words or Zenith/TETR.IO quest names are queued at the top of the screen. Type the active word on your keyboard (or click the compact virtual keyboard in the card section), then press **SPACE** or **ENTER** to commit and climb the tower.

- Use **BACKSPACE** to fix typos (**Ctrl+BACKSPACE** clears the input buffer).
- Optional Chinese word meanings appear beneath the active word; toggle them anytime in **CONF** or with **F9**.
- In **EX** (Expert) mode, the virtual keyboard expands to a 40-key layout with a `0–9` number row and **SHIFT**.
- Clear words with no typos to earn a **perfect pass**, gaining extra attack and building your **B2B** chain. At **B2Bx4**, Surge charges up and unleashes all at once when your chain ends on an imperfect pass.
- All 9 upright and reversed mods are unlocked and compatible even when all 9 are enabled at once (Swamp Water Pro / Abyss).
- **Special cameos**: ?

## Mod Effects

### Expert (`EX`)

- Adds **random uppercase letters and digits** to words, **linearly amplified by floor** (case-sensitive, exact digits required).
- Switches the virtual keyboard to the **40-key layout** (`0–9` + **SHIFT**).
- Enables **Hard Mode**: per-letter XP bonus is disabled.
- Speed decays faster (`leakSpeed = 5` instead of `3`).
- Lobby buttons trigger on **release** instead of press (in-game typing remains immediate on key press).
- Occasionally spawns exact handles from the Zenith Clicker credits & contributors list (`4%` chance per quest, unmutated).

### No Hold (`NH`)

- **BACKSPACE** and **DELETE** are disabled during normal typing (the virtual keyboard dims Backspace and labels it `LOCKED`).
- When combined with **AS** (`All-Spin`), Delete/Backspace remains usable **only** to clear an active Delete lockout, and `NH` adds **+2** lockout taps (`+4` with `rNH`).

### Messiness (`MS`)

- Increases chaotic word-tier variance (`30%` chance to shift tier by `±1`) and slightly boosts Zenith quest-word frequency (`40%`).
- Starting on **Floor 5**, swaps **1 adjacent pair** of distinct letters inside normal words.
- Words gently oscillate vertically on screen.

### Gravity (`GV`)

- Starts a **per-word countdown** on your first keystroke (or after `2.6s` idle).
- Base time scales down by floor (`9s` on F1 down to `4.5s` on F10) plus **`+0.30s` grace per character beyond 5** (counting `VL` extra taps and `EX` digits).
- When time runs out, the current input **auto-commits** (an empty buffer counts as a wrong commit, deals damage, and resets the timer cleanly).

### Volatility (`VL`)

- Marks **1 letter** per word (2 letters on **Floor 6+**) as **volatile**, highlighted orange with a `[2]` tap counter.
- Volatile letters must be pressed **twice** to charge and advance.

### Double Hole (`DH`)

- Shifts word difficulty up by **+1 tier**.
- Masks lookahead words in the queue as underscores (`_`): hides **Q2 and Q3** normally, or **only Q3** when combined with **DP** (`Duo`) so both active dual targets stay readable.

### Invisible (`IN`)

- Words **flash every 2 seconds** (visible briefly, fading nearly invisible between flashes, and reappearing on a typo).
- Desaturates word colors to monochrome and masks typed input as `*`.
- Hides virtual keyboard next-key, shift, and commit hints (while keeping `AS` Delete lockout feedback visible).
- Chinese word meanings fade and flash in sync with Q1.

### All-Spin (`AS`)

- Typing the final correct letter **auto-commits immediately** — no Space/Enter needed.
- On a **mistake**: clears the input box, deals wrong-commit damage, and locks typing until you press **DELETE/BACKSPACE** **`4 + floor` times** (plus `+2` under `NH`, `+4` under `rNH`), displayed in a digitalized **LED font**.

### Duo (`DP`)

- **Dual-target typing** with split **15 / 15 HP** shared between you and an ally.
- Both **Q1** and **Q2** are live targets (matching Q2 highlights pink on the word and virtual keyboard). Completing Q2 removes Q2 while keeping Q1; passing any word swaps active control.
- When one player is KO'd, attack and XP are halved until **Revive tasks** are completed. Revive prompts are **mod-aware** (excluding `pass_imperfect` / `b2b_break_4` under `rAS` and `keep_no_commit` under `GV`/`rGV`).

## SPOILERS

<details>
<summary>
Make sure you've discovered most contents before reading this section!
</summary>

### Hard Mode

**Expert and Reversed All-Spin (non-Ultra) activate Hard Mode:**

- Typing correct letters no longer grants `+0.25 XP` per character.

### The Tyrant (`rEX`)

- **Has ALL the effects of Expert, plus...**
- Harsher fatigue (`Fatigue.rEX`) and stronger uppercase/digit scaling (`1.25x` digit rate, `+8%` uppercase chance).
- **You fall downward** instead of passively climbing, accelerating with floor.
- Staying on the same floor over **30 seconds** steadily increases wrong-commit damage (`+0.05/s`).

### Asceticism (`rNH`)

- **Disables the `+1` attack bonus** on perfect passes.
- Reduces the visible **next queue** to **2 words** (still keeps both Q1 and Q2 live for `DP`).
- **Hides Chinese word meanings** during play.
- Adds **`+4`** Delete lockout taps when combined with **AS**.

### Loaded Dice (`rMS`)

- Stronger tier chaos (`55%` chance to shift tier by `±2`) and `50%` Zenith quest-word frequency.
- Swaps **2 adjacent letter pairs** on normal words (**3 pairs** on Floors 9–10).
- Stronger vertical word wave oscillation.

### Freefall (`rGV`)

- Faster base countdown (`7s` on F1 down to `2.8s` on F10) with tighter grace (**`+0.18s` per character beyond 5**).

### Last Stand (`rVL`)

- Marks **2–3 letters** per word as volatile (3 letters on **Floor 5+**).
- Required taps scale with floor: **2 taps** (F1–3), **3 taps** (F4–7), and **4 taps** (F8+).

### Damnation (`rDH`)

- Shifts word difficulty up by **+2 tiers**.
- `30%` chance to draw multi-word community combo sequences from `WordData.comboExtra`.
- Keeps lookahead masking active (Q3 only when `DP` is active, Q2 & Q3 otherwise).

### The Exile (`rIN`)

- **Has ALL the effects of Invisible, plus...**
- Words **fade away** rapidly after appearing (faster on higher floors; reappearing on wrong commits unless Ultra).
- Chinese word meanings fade in sync with Q1.

### The Warlock (`rAS`)

- **Auto-commits immediately** without Space/Enter.
- **B2B >= 4** sends **`+1` bonus attack**, while imperfect passes send **0 attack**.
- **One mistake deals lethal damage (`1e99`)** — instant run fail normally; with a living **DP** ally, KOs the active player, swaps to the ally, and triggers Revive (a 2nd mistake ends the run).

### Bleeding Hearts (`rDP`)

- **Has ALL the effects of Duo, plus...**
- Special fatigue (`Fatigue.rDP`) and **`rankLimit = 8 + 4 * M.EX`**, with `dmgHeal = 3` initially.
- Wrong commits deal **`0.5` bleed damage** to your ally as well.
- While reviving past **60 seconds**, `dmgHeal` decays by `0.05/s`.

<details>
<summary>
This is not the end!  
But only for pro players who desire all details.  
Get X+ rank before reading this section.
</summary>

### Ultra Mods

You can somehow enable "Ultra Mode" and all reversed mods become Ultra Mods.

Except uEX, ultra mods no longer enable Hard Mode.

But any of them will set the attack-altitude multiplier to 62%.

Ultra mods are considered as reversed mods on score, achievements, etc.

### PSYCHOTIC SOVEREIGN （`uEX`）

- Cards are 30px (27%) closer together!
- You can fall past floor boundaries!

### ASCENDED VIRTUE （`uNH`）

- Breaking Surge does not send attack! (still gives +1 XP per B2B)
- Promotion fatigue won't recover on reaching 50% of the XP bar!

### ENTROPY （`uMS`）

- Shuffle all cards at each side of the last flipped card instead of only two cards!

### COLLAPSING GALAXY （`uGV`）

- The auto-commit timer won't refresh on RESET and starts instantly!

### DIMINISHING VOLITION （`uVL`）

- Every button now takes four presses!

### BLASPHEMY （`uDH`）

- Combo names are heavily jumbled! (only first and last letter are safe)

### PARADOXICAL NIHILITY （`uIN`）

- Quests will fade out forever!

### DEPRAVED GRIMOIRE （`uAS`）

- Flipping a burned card now causes an instant defeat!

### SEVERED EDEN （`uDP`）

- Activating the Duo card no longer swaps players.
- Deal ~54% more damage to the inactive player from attacks!

</details>

## Behind the Scenes

### Clicker Rating (CR)

Just like TR, the maximum value is 25000,  
but CR is calculated from:

1. Best Height (5k)
1. Best Time (5k)
1. Mod Completion (3k)
1. Mod Speedrun (2k)
1. Zenith Point (3k)
1. Daily Challenge (2k)
2. Achievement (5k)

For the exact formula, see function `calculateRating()` in this [file](/module/scene/stat.lua)

### Zenith Point (ZP)

You gain ZP after a run, with `ZP = altitude * multiplier`, which `multiplier` is taken from:

|   Mod    |  EX   |    NH     |  MS   |  GV   |    VL     |  DH   |  IN   |  AS   |  DP   |
| :------: | :---: | :-------: | :---: | :---: | :-------: | :---: | :---: | :---: | :---: |
| Upright  |  1.4  |    1.1    |  1.2  |  1.1  |    1.1    |  1.2  |  1.2  | 0.85  | 0.95  |
| Reversed |  2.6  | 1.4+.05*M |  1.7  |  1.2  | 1.2+.02*M |  1.6  |  1.6  |  1.0  |  2.1  |

> **Special Bonuses** (applied when both activated):  
> rMS+rGV 1.1x  
> rEX+rVL 1.2x  
> rDH+rIN 1.4x  
> rEX+rDP 0.84x

> M = [Total Mod Count] -1  
> `Hard Mode Decay` = 0.99, applies `number_of_EX_or_Rev - 1` times  
> `multiplier` forced to `100x` for all revs *(99.99x Originally)*

Total ZP is soft-capped by your skill:

```lua
local newZP = STAT.zp +
    zpGain *                           -- base ZP gain
    icLerp(26, 16, STAT.zp / zpGain) * -- soft cap: slow down after 16x, stop at 26x
    (Daily.actived and 2.6 or 1)       -- gain 2.6x on daily challenge
```

Total ZP decays ~2.6%/d. `ZP*= e^(-0.026)`

Also, DC Highscore decays ~6%/d. `DC*= e^(-0.0626)`
</details>

## Clicker League design draft

## a version by a community member

**Main idea**: Sending attacks to knock out your opponent and sending mod effects to disturb them

**Sending Attack**: Now your attacks will deal damage directly to the opponent's HP after some time, but the opponent is also able to cancel them.

**Sending Mod**: Breaking surge will apply mod(s) on your opponent for some time.

The game ends when a player's HP reaches zero.

## another version by MrZ

**Main idea**: Sending mod effect to an opponent

Two players start the run, using most of the same gameplay as in single player.

**Sending Buffer**: Your attack power is converted into a corresponding duration of "time" (1 attack = 1 second) and stored in this buffer.  
When the buffer remains inactive (no increase) for 3 seconds or you take time-based damage, the stored time will be sent to the opponent. The last card you activated is the effect you will send.

**Cancelling**: Before sending `effect-time` to the opponent, it will try to cancel the same effect currently active on you, with a 2x multiplier.  
For example, it's not possible to force EX on the opponent if you already have EX.

**Sending**: After cancelling, any excess time in the sending buffer is sent to the opponent.

The game ends when a player's HP reaches zero.
