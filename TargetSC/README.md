# TargetSC — elemental resonance

Skillchain and magic burst rings drawn in 3D around your target in Final
Fantasy XI (Windower 4): each open skillchain's elements, its window, every
magic burst that lands, and a short animation when a skillchain or burst
finishes the target off.

## Install

1. Close every FFXI client (the `libs/_TargetSC.dll` renderer can't be
   replaced while a client has it loaded).
2. Copy the `TargetSC` folder into `Windower/addons/`.
3. In game: `//lua load TargetSC` (add it to your autoload to keep it).

Settings are saved per character in `TargetSC/data/settings.xml`.

## Commands

| Command | What it does |
|---|---|
| `//tsc on` / `off` | Turn the rings on or off. |
| `//tsc display sc\|mb\|both\|off` | Skillchain rings, magic burst effects, or both (default both). |
| `//tsc opacity <0-1>` | Overall ring opacity. |
| `//tsc scale <0.25-3>` | Ring size around the target. |
| `//tsc height <0.25-3>` | Raise or lower the rings to suit the target's model. |
| `//tsc kill on\|off` | Kill animations when a skillchain or burst defeats the target. |
| `//tsc ghost <0-1>` | How faintly the rings show through floors, walls and characters (0 = off). |
| `//tsc frames full\|even\|classic` | Animate every frame (default) or at a lighter 30 per second. |
| `//tsc preview demo` / `preview mb` | Watch a skillchain (with bursts) on your target, or yourself. |
| `//tsc preview kill sc` / `kill mb` | Watch the kill animations. |
| `//tsc preview off` | Stop a preview. |
| `//tsc reset` | Restore the default look. |
| `//tsc status` / `debug on\|off` | Report state; log events to `data/TargetSC-debug.log`. |
| `//tsc restart` / `unload` | Reload or unload safely. |
| `//tsc help` / `help tuning` | This list / every look-tuning command (advanced). |

## 0.20.2 Test8.0-8.2 — TargetSC on its own

- **Test8.0** The Skillchains HUD bars, learning list, demo and every
  `//tsc sc` command were removed (`//tsc sc` now just says so). The
  skillchain detection engine is unchanged; `data/skillchains-settings.xml`
  is no longer read and can be deleted.
- **Test8.1** The engine hands each event to the rings directly (no internal
  command text built and parsed again).
- **Test8.2** `//tsc help` lists only the commands above; `//tsc help tuning`
  lists every look setting, all still working. New `//tsc reset`
  (= `//tsc preset default`). The default look is Cioara's settings of
  2026-12-11, including the SC kill seam (size .6, grow 4, opacity .6,
  curve 8, time .9).

## Changelog

## 0.19.31 unified Test7.31 — SC kill seam glyph: growth curve and its own length (Lua only)

- **`//tsc kill seam curve <1-8>`** (default 2 = Test7.30): how sharply the
  center glyph's growth starts. Higher = it bursts outward fast at first,
  then slows to a crawl as it fades. 4-6 gives a strong "pop".
- **`//tsc kill seam time <seconds>`** (default -1 = the whole kill, `kill
  time`): the glyph's own life. Shorter = it grows and fades out sooner while
  the ghost halves keep going. It can't run longer than the kill.
- Starting size is still **`//tsc kill seam size`**; end size = size x
  `kill seam grow`; starting brightness = `kill seam opacity`.
- Try it with `//tsc preview kill sc`.

## 0.19.30 unified Test7.30 — SC kill: the center glyph grows and fades with the ghost halves (Lua only)

- With `//tsc kill seam style glyph` (the default look), the upright glyph in
  the center of an SC kill no longer flashes out after `kill sc seam` seconds.
  It stays through the whole kill, fades on the same curve and flicker as the
  white ghost halves, and grows smoothly (fast, then slowing) to 1.5x its size
  by the end (`kill time`).
- **`//tsc kill seam follow on|off`** (default on; `off` = the old quick flash).
- **`//tsc kill seam grow <1-4>`** (default 1.5): how big it gets by the end.
- **`//tsc kill seam opacity <0-1>`** (default 1): how bright it starts.
- `//tsc preset classic` keeps the old flash. Saved settings keep any values
  you set before; these three are new, so everyone gets the defaults.
- Try it with `//tsc preview kill sc`.

## 0.19.29 unified Test7.29 — Cioara's look is the default; HUD ribbons off (Lua only)

- **Defaults = Cioara's settings.xml of 2026-11-23** (global + cioara merged;
  246 of 467 visual values changed, plus `frames full`). `//tsc preset
  cioara` is the same snapshot.
- **`//tsc preset classic`**: the Test7.28 defaults, if you want them back.
- **The Skillchains HUD ribbons are off by default** (`data/skillchains-settings.xml`,
  `Resonance.display`; `//tsc sc default` also resets to off). Turn them on with
  `//tsc sc display sc|mb|both`. Learning still runs while they are off.
- Saved settings win over defaults. A character whose settings.xml already
  holds the old values keeps them until `//tsc preset default` on that
  character (or the file is deleted); the same for `//tsc sc display off`.
- Sharp halves/quarters on the level-2/3 discs: `//tsc discs blend split`
  (`firm` is Cioara's; `gradient` the even fade).

## 0.19.28 unified Test7.28 — new DLL 0.16.0: ghost pass (close every client to install)

- **New `libs/_TargetSC.dll` (native 0.16.0).** Close every FFXI client before
  copying it over.
- **`//tsc ghost <0-1>`** (.3; `ghost off` = 0): everything below the MB ring
  (ground discs, the lit/under/awakening discs, the property glyph, ground
  rings) also shows where the floor, a wall or a character hides it, at
  this fraction of its opacity. Everything at or above the MB ring (and the
  MB ring itself) is hidden as before. A depth test can't tell the floor from
  feet, so a ground disc behind someone's feet shows faintly over them.
- **`//tsc ghost lift <n>`** (.003): for Radiance and Umbra the MB ring counts
  this much higher, so the pieces at its height ghost too.
- Only while an MB ring is up (not during an opener).

## 0.19.27 unified Test7.27 — Umbra glyph shimmer far; faster spins (Lua only)

- **`//tsc umbra glyph shimmer far <0-1>`** (0): Umbra's own far-side
  opacity for its glyph shimmer (0 = only the patch shows). It no longer
  uses `glyph shimmer far`.
- **`//tsc umbra glyph shimmer spin before|after <x>`** now takes -60 to 60.

## 0.19.26 unified Test7.26 — MB ending: glyph meets the ring; Umbra glyph shimmer (Lua only)

- **`//tsc mb ending glyph ring|converge`** (ring): with `ring`, the large MB
  glyph stays at the MB ring's height (and comes down with it in the
  ending), and only lights for magic bursts and the window's opening flash;
  it no longer whitens on the ground at the end. `converge` = the earlier
  look. Levels 1-3, clapper MB style; Radiance/Umbra keep their own glyphs.
- **`//tsc glyph meet on|off`** (on): as the MB ring falls, the property
  disc's glyph grows from its own size to the ring's, reaching it as the ring
  touches down, then fades out with it. Over that time its shimmer patch
  narrows and brightens:
  **`glyph meet opacity <0-1>`** (1: its final opacity, the real value),
  **`glyph meet gain <0-1>`** (1: final shimmer gain),
  **`glyph meet width <deg>`** (15: final shimmer half-width).
- **`//tsc umbra glyph shimmer on|off`** (on): the glyph on Umbra's black
  disc no longer vanishes at the flash; it shimmers wide before the flash and
  narrow after, until the end: **`umbra glyph shimmer before|after <deg>`**
  (180 / 15), **`umbra glyph shimmer spin before|after <x>`** (1 / 1, x the
  disc's turn; the patch carries on from where it was).

## 0.19.25 unified Test7.25 — new DLL 0.15.0: glyph shimmer; level-2 under disc (close every client to install)

- **New `libs/_TargetSC.dll` (native 0.15.0).** Close every FFXI client before
  copying it over.
- **`//tsc glyph shimmer on|off`** (on): on every link's property disc glyph
  (levels 1-3), a bright patch turns with the lit disc, riding over its lit
  side: the lines there go toward white and opaque, and the lines on the far
  side go fainter. It keeps running through magic bursts.
  - **`glyph shimmer spin <x>`** (1): turns this many times the lit disc's speed
    (1 = stays over the lit side).
  - **`glyph shimmer width <deg>`** (-1 = auto: 45 for a quarter lit disc, 70
    otherwise): half-width of the patch.
  - **`glyph shimmer far <0-1>`** (.35): how visible the far side stays (0 =
    clear). **`gain <0-1>`** (.8): how white/opaque the patch gets.
  - **`count <1-4>`** (1): patches around the glyph. **`offset <deg>`** (0).
- **`//tsc lit sliced <property> on|off`**: the sliced center now goes by
  property; Darkness and Compression by default. `//tsc lit sliced off` keeps
  only that list; `on` = every lit disc.
- **`//tsc level2 under on|off`** (on): level-2 links get an under disc in the
  property's own two colors (no color swing), like the Darkness/Light under
  discs. Every value follows `darkness under` until you set its own:
  **`level2 under opacity|size|spin|depth <n|same>`**, **`direction
  same|reverse|darkness`**, **`fade <center|same> <edge|same>`**. The Test7.24
  level-2 lit disc (`lit level2`, `lit2 ...`) stays available, off.

## 0.19.24 unified Test7.24 — new DLL 0.14.0: level-2 lit disc, Light under disc (close every client to install)

- **New `libs/_TargetSC.dll` (native 0.14.0).** Close every FFXI client before
  copying it over. It adds a "sliced center" for gradient discs: a clear part
  stays clear all the way to the middle, and the lit parts fade from the
  center out to the edge.
- **`//tsc lit level2 on`**: level-2 links get their own lit disc: the property
  disc's two colors as two lit quarters, each fading toward its clear
  neighbors and toward the edge (more opaque at the center). No color
  cycling. **`//tsc lit2 shape opposite|half`** (opposite): the two colored
  quarters facing each other, or side by side as one half.
  **`lit2 opacity <0-1>`** (.6, the real opacity), **`size`** (1),
  **`spin`** (2), **`depth`** (.003), **`fade <center> <edge>`** (1 0). Its
  white flash-in follows `lit start` and `lit flash`.
- **`//tsc lit sliced on|off`** (off): the level-1 and level-3 lit discs fade
  the same way (clear side clear to the middle, edges fading with `lit fade`).
- **`//tsc light under on|off`** (on): level-3 Light gets an under disc like
  Darkness, in Fusion/Fragmentation. Every value follows the matching
  `darkness under` value until you set its own:
  **`light under opacity|size|spin|cycle|depth <n|same>`**,
  **`light under direction same|reverse|darkness`**,
  **`light under fade <center|same> <edge|same>`**.
- Try it with `//tsc preview mb` (level 2 at 17 s) and `//tsc preview mb light`.

## 0.19.23 unified Test7.23 — level-3 lit discs, Darkness looks (Lua only)

- **Awakening ending** now on for Umbra too by default
  (`//tsc awakening ending umbra off` to turn it off).
- **`//tsc lit level3 on`** now gives Light its lit disc and Darkness its own
  pure black lit disc turning under the property disc (`lit level3 light` =
  Light only, as before).
- **`//tsc lit light white|mix`** (white): Light's lit disc in its white center
  color, or `mix` = the average of the Light disc's colors (the earlier look).
  **`//tsc lit darkness black|mix`** (black): the same choice for Darkness.
- **`//tsc darkness under on|off`** (on): Umbra's Gravitation/Distortion disc
  under the level-3 Darkness property disc (below the black lit disc), with
  its own settings: **`darkness under opacity <0-1>`** (.6, the real opacity,
  NOT x addon opacity), **`size`** (1.3 x the property fill), **`spin`** (2 x
  the property disc), **`direction same|reverse`**, **`cycle <s>`** (3, one
  color swing), **`depth`** (.006 under the property disc), **`fade <center>
  <edge>`** (1 0).
- **`//tsc darkness awakening void|white`** (white): the Darkness link's
  awakening disc in pure black. **`//tsc darkness flash void|white`** (white):
  the Darkness property fill flashes toward pure black instead of white (its
  glyph lines keep their usual flash); the black lit disc then flashes in
  black too.
- Try it with `//tsc preview mb dark`.

## 0.19.22 unified Test7.22 — awakening disc as the MB ending; lit disc matches the property disc (Lua only)

- **`//tsc awakening ending on|off`** (default on): when an MB window's ending
  starts and the MB ring begins to descend, the white awakening disc comes
  back at the full size it grew to in the opening, just under the MB ring,
  riding down with it. Its opacity rises fast and eases out, reaching full
  as the ring reaches the glyph on the ground, then it fades out with the
  ring (with `mb ending style converge`, over `mb ending fade`). It keeps the
  awakening disc's center-to-edge fade (`awakening fade`). Clapper MB style.
- **`//tsc awakening ending level1|level2|level3|radiance|umbra on|off`**: all
  on by default except umbra.
- **`//tsc awakening ending opacity <0-1>`** (1, the real opacity, NOT
  multiplied by the addon opacity), **`curve <0.2-8>`** (3; higher = faster at
  first), **`gap <n>`** (.005 under the ring).
- Only the last window of a chain reaches its ending (a new link replaces the
  open window). `//tsc preview mb light` ends on a Light window; `preview mb`
  ends on Umbra, which is off by default.
- **Lit disc** now takes the property fill's own final colors, every flash
  included (Light's elements look: its white center). The property fill
  itself never whitens at the window's end; it only fades, and the lit disc
  fades with it. `lit bursts off` = the plain property color.
- **`//tsc lit level3 light|on|off`** (light): `light` = only Light skillchains
  at level 3, `on` = every level-3 skillchain.

## 0.19.21 unified Test7.21 — lit disc under the property disc (Lua only)

- **`//tsc lit on|off`** (default on, level-1 links only): a new disc just
  under a link's property disc, between it and the white awakening disc. One
  side is lit in the property disc's color, as if that side of the property
  disc were lighting the ground while it turns; the other side is clear. It
  flashes in white with the property disc and fades to the color. Separate
  from the awakening disc, which is unchanged.
- **`//tsc lit level1|level2|level3 on|off`**: which link levels get it.
- **`//tsc lit shape half|firm|quarter`** (half): soft half, a firmer half
  (holds its color, then meets the clear side), or one quarter lit.
- **`//tsc lit start both|one`** (both): flash in with the whole disc white, or
  with only the lit side. **`lit flash <s>`** (.4) = seconds from white to color.
- **`//tsc lit spin <x>`** (2): turns this many times the property disc's speed.
- **`//tsc lit cycle <s>`** (0 = off): seconds for the lit side to swap to the
  other side and back (half: the two halves; quarter: opposite quarters).
- **`//tsc lit size <x>`** (1, x the property fill), **`lit opacity <0-1>`**
  (.6, the real opacity: NOT multiplied by the addon opacity or discs
  opacity), **`lit fade <inner> <outer>`** (1 1), **`lit depth <n>`** (.003
  under the property disc).
- **`//tsc lit bursts on|off`** (on): takes the property disc's burst flash and
  MB intro whitening; it never follows the closing whitening.
- Try it with `//tsc preview mb` (level-1 Scission link).

## 0.19.20 unified Test7.20 — new DLL 0.13.0: clean glyph ends, SC kill rework (close every client to install)

- **New `libs/_TargetSC.dll` (native 0.13.0).** Close every FFXI client before
  copying it over. The property glyph no longer draws the small cap lines
  where the cross arms meet the circle.
- **SC kill look:** a skillchain kill now always shows a frozen, fully unfolded
  Light skillchain at its window opening, all in the ghost white, whatever the
  chain was. `//tsc kill sc look current` brings back the chain's own look.
- **`//tsc kill sc glyph split|flash`** (default split): the glyph on the
  property disc now splits down the middle and rides apart with the halves.
  `flash` = the old flash-out. Needs the 0.13.0 DLL.
- **`//tsc kill seam style line|glyphs|glyph`** (default line): `glyphs` = two
  upright MB glyphs standing on the faces of the cut, riding apart with the
  halves; `glyph` = one upright glyph flashing where the line was.
  **`//tsc kill seam size <0.2-4>`** (default 1) scales them.
- Try it with `//tsc preview kill sc`.

## 0.19.19 unified Test7.19 — pure Light and Dark magic bursts (Lua only)

- **`//tsc mb pure both`** (also `light`, `dark`; default `off`): a Light magic
  burst turns the MB bloom, the rims of the property disc and every MB glyph
  pure white at full opacity, past the addon's own opacity; a Dark burst turns
  them pure black, a total void. The disc center stays clear. Each part fades
  back on its own clock: **`mb pure disc <s>`** (1.5), **`mb pure glyph <s>`**
  (2.5, the disc's lifted glyph and the bloom's glyph copies), **`mb pure ring
  <s>`** (4, the large glyph at the MB ring).
- **`//tsc mb pure flash <0-1>`** (default 0): lets the Dark bloom start with
  its usual white-hot strike before going black.
- **`//tsc preset cioara`** is now your 05:21 look.

## 0.19.18.1 unified Test7.18.1 — settings warning fix (Lua only)

- Timed awakening fade ends (`//tsc awakening [stage] fade until <1-9>`) are now
  saved as `4s` instead of `4`. A bare number read back from settings.xml as a
  number and set off Windower's "Mismatched setting types" warnings on every
  load and save. Old values convert themselves the first time the addon loads.

## 0.19.18 unified Test7.18 — MB ring hold, soft shimmer, Compression back glow, white opener glow (Lua only)

- **`//tsc mb ring hold <0-4>`** (default 0 = off): after a magic burst's quick
  white flicker, the MB ring stays the pure burst color for this many seconds,
  with its own color cycle paused, then eases back over **`mb ring ease
  <0.05-3>`** seconds (`-1`, the default, = the usual strike fade).
- **`//tsc mb shimmer style ripple|soft`** (default ripple): `soft` replaces
  the 9 Hz ripple on the glyph's burst glow with a bright side that turns
  around it. `mb shimmer turn <-3-3>` (.5 turns a second), `mb shimmer soft
  <0-1>` (.8, how bright that side is), `mb shimmer decay <0.5-8>` (3, higher =
  fades faster; applies to both styles).
- **`//tsc dark back compression`**: the violet back side only on Compression
  rings. **`//tsc dark back spin <1-6>`** (default 1): those glows turn this
  many times faster than their ring.
- **`//tsc opener glow white`**: every opening-weaponskill property glows white.
- **`//tsc preset cioara`** is now your 04:10 look plus opener glow white and
  Compression back glow (gain .5, spin 3).

## 0.19.17 unified Test7.17 — Dark glow per surface, black MB ring core, `preview dark mb` (Lua only)

- **`//tsc dark glow opener|rings|mb|burst <choice>`**: in the void look, each
  surface can have its own glow color (same choices as `dark glow`, plus `same`
  to follow `dark glow`). opener = the opening weaponskill's Dark arcs; rings =
  SC ring glows and the Darkness halo; mb = the MB ring's glow; burst = Dark
  magic bursts (default `mb`: they follow the MB glow).
- **`//tsc dark mb core black|glow`** (default glow): `black` keeps the MB
  ring's Dark phase pure black, with only its glow in the MB glow color.
- **`//tsc dark back on|off`** (default off): an SC ring's glow has an opaque
  side and a transparent side; with `on`, a Dark transparent side glows in the
  MB glow color instead. `//tsc dark back <0-3>` scales that side (default 1).
- **`//tsc preview dark mb`**: the Requiescat demo with fifteen Dark bursts
  (before windows open, inside them, over the next link's white intro, through
  Umbra's collapse and the final ending).

## 0.19.16 unified Test7.16 — Dark "void" look, stronger awakening discs (Lua only)

- **`//tsc dark void`** (default `classic`): the Dark element (Compression,
  Gravitation, Darkness, Dark bursts) is drawn like the Dark Elemental: pure
  black cores lit by a violet glow. Every glow on a dark color turns violet, and
  so do Dark magic bursts and the MB ring's dark phase, so they never vanish.
  `//tsc dark classic` switches back.
- **`//tsc dark glow elemental|indigo|tint|<r g b>`**: the violet. elemental
  130,70,255 (default; the Dark Elemental's glow at full strength), indigo
  90,60,255 (bluer), tint 132,74,224 (the L3 Darkness halo), or your own.
- **`//tsc dark disc black|violet|classic`**: in the void look, the Dark parts of
  property discs: pure black (default), the glow violet, or the old flat color.
- **Awakening opacity now goes up to 4** (overall and per stage). It multiplies
  the addon opacity, so at your .27 opacity even 1 could only reach .27; try 3-4.

## 0.19.15 unified Test7.15 — awakening disc per level, opener converge start (Lua only)

- **`//tsc awakening opener|level1|level2|level3 opacity <0-1|same>`**: the
  white awakening disc's opacity for the opening weaponskill, or for a link of
  that level. `same` (default) uses `awakening opacity`.
- **`//tsc awakening opener|level1|level2|level3 fade until same|default|open|close|<1-9>`**:
  when that stage's disc finishes fading. `same` (default) uses `awakening fade until`.
- **`//tsc rings converge opener <0.05-1|same>`** (default 1): opener arcs start
  closing from the top of the sky's descent; L2/L3 strands keep `converge from`.

## 0.19.14 unified Test7.14 — strands and opener arcs converge, Umbra slow curve, Requiescat with Sequence (Lua only)

- **`//tsc rings converge on|off`** (default on): as the sky ring lands at the
  end of a window, the stacked strands of level 2 and level 3 rings, and the
  separate property/element arcs of an opener, close into one ring, meeting
  exactly as the sky lands. **`rings converge from <0.05-1>`** (.35) is how much
  of the sky's descent is left when they start to merge.
- **`//tsc umbra slow curve in|out`** (default in): with `umbra under slow` on,
  the multicolored under disc now stays near full speed after the flash and
  slows harder toward the end of `slow time`. **`umbra slow power <1-8>`** (3)
  makes it hold speed longer. `out` is the Test7.12 slowdown.
- `preview demo requiescat` / `preview earth mb`: the Requiescat opener now has
  its third property with Sequence (Gravitation, Scission, Darkness).

## 0.19.13 unified Test7.13 — Earth color choices, Requiescat and Earth MB previews (Lua only)

- **`//tsc earth classic|gold|scission|crystal|<r g b>`** (default classic): the
  Earth element's color in rings, discs and bursts. classic 176,114,48 is the
  earlier look; gold 230,190,70 is xivcrossbar's spec; scission 255,165,0 is the
  Scission icon's orange; crystal 216,146,64 is the earth elemental's crystal.
  `//tsc earth 200 150 60` tries any color. Changes show at once, even mid-preview.
- **`//tsc preview demo requiescat`**: Requiescat opens (Gravitation + Scission),
  then Gust Slash (Detonation), Nightmare Scythe (Gravitation), Rudra's Storm
  (Darkness), and Requiescat with Sequence closes Umbra. No bursts.
- **`//tsc preview earth mb`** (also `preview mb earth`): the same chain with ten
  Earth magic bursts in the Gravitation, Darkness and Umbra windows, including
  quick doubles, bursts that overlap the next link's white intro, and two in the
  final MB ending.

## 0.19.12 unified Test7.12 — Umbra pulse range, under disc slowdown, disc flash, cioara preset (Lua only)

- **`//tsc umbra mb floor <0-1>`** (default 0): how bright the Umbra MB ring stays
  between pulses (0 = clear). **`umbra mb strength`** now goes up to 3, so the
  brightest pulse can be brighter.
- **`//tsc umbra under slow on|off`** (default off): after the ring flash-out the
  multicolored under disc slows, easing out over `umbra slow time <s>` (2) to
  `umbra slow to <0-1>` x its speed (0 = it stops).
- **`//tsc umbra disc flash on|off`** (default off): the black disc flashes white
  with the last ring flash (as the MB glyph vanishes), then returns to black
  over `umbra flash fade <s>` (.3).
- **`//tsc preset cioara`**: Cioara's whole current look (2026-11-22). The old
  `killala` preset is still there.

## 0.19.11 unified Test7.11 — own MB flicker per level 4, Umbra wobble after the flash (Lua only)

- **`//tsc radiance mb flicker <0-1|same>`** and **`//tsc umbra mb flicker <0-1|same>`**
  (default same = `mb level4 depth`). Radiance's flicker replaces its breath;
  Umbra's is added on top of its pulse (or breath with `umbra mb classic`).
  `mb level4 breath` still turns both off.
- **`//tsc umbra wobble after on|off`** (default off): after the ring flash-out
  the ground wobble (black disc, MB ring at the disc, glyphs) starts again and
  grows shakier toward the MB deadline. `umbra wobble peak <0-40>` (4 x the
  level 4 hum amplitude at the deadline), `wobble curve <0.2-6>` (2, higher =
  stays calm longer), `wobble speed <0.2-6>` (2 x the hum rate at the deadline).

## 0.19.10 unified Test7.10 — bare settings report their value (Lua only)

- Typing a number setting with no value (or a value outside its range) now
  shows the current value along with the range, for example
  `//tsc rings level4 gap` -> `Use //tsc rings level4 gap <-0.2-0.3>. Now 0.030.`
  This covers the TargetSC animation settings (`rings`, `mb`, `discs`, `radiance`,
  `umbra` and the rest); the skillchain bar's `//tsc sc ...` settings are unchanged.

## 0.19.9 unified Test7.9 — Level 4 MB ring flicker (Lua only)

- **`//tsc mb level4 flicker|breath`** (default flicker): on Radiance and Umbra
  links the MB ring's brightness flickers like the skillchain bar's level 3/4
  border, `(.37 + .63 sin^2 23t) x (.72 + .28 sin^2 28t)`, instead of breathing.
  `breath` is the earlier look; the killala preset keeps it.
- **`//tsc mb level4 depth <0-1>`** (default 1): 1 = the bar's full swing,
  0 = steady.
- Umbra's `umbra mb pulse` (the white pulses all window long) still replaces
  the ring's brightness, so the flicker shows on Umbra only with `umbra mb classic`.

## 0.19.8 unified Test7.8 — Level 4 rings grow out of the MB ring (Lua only)

- With `rings level4 expand mb`, the innermost level 4 ring now grows outward
  from the MB ring as you see it (for Umbra including `umbra mb size`) and the
  other three spread outward from the innermost ring, on the same time and ease.
  No ring shrinks. Radiance's rings now surround its MB ring instead of overlapping it.
- **`//tsc rings level4 gap <-0.2-0.3>`** (default .03): how far outside the MB
  ring the innermost ring ends, as a fraction of the SC ring size.
- **`//tsc rings level4 spacing <0-0.2>`** (default .075): distance between the rings.
- `rings level4 collapse into` now aims at the drawn MB ring (Umbra's size too).
- `expand ground` keeps the Test7.7 final sizes.

## 0.19.7 unified Test7.7 — Level 4 collapse (Lua only)

- **`//tsc rings level4 open collapse|pop`** (default collapse): a Radiance or
  Umbra link that follows a level 3 starts by turning all the level 3 rings
  (ground and sky) white where they were and collapsing them, very quickly
  (.12 s), into one ring. The four level 4 rings then appear overlapping at
  that spot and expand into their concentric arrangement: fast at first,
  then easing gently until the window opens. Level 4 shows ground rings only.
  `pop` is the earlier look (one white ring for .16 s); the killala preset keeps it.
- **`//tsc rings level4 collapse ground|mb|into`** (default into): where the
  level 3 rings meet. ground = the level 4 ground ring height; mb = the MB
  ring's height at the SC ring size (one ring concentric with the MB ring);
  into = onto the MB ring itself, so its glow shows through.
- **`//tsc rings level4 expand ground|mb`** (default mb): where the four rings
  live, around the MB ring or at the ground ring height. With the MB ring
  hidden (`display sc`) both settings fall back to ground.
- `rings level4 collapse time <0-0.3>` (.12), `rings level4 expand time <-1-5>`
  (-1 = until the window opens), `rings level4 ease <1-8>` (6).
- With no level 3 before it (`preview chain`), the four rings expand from one
  ring on the first frame. Levels 1-3 are unchanged.

## 0.19.6 unified Test7.6 — Level 2 rings split open (Lua only)

- **`//tsc rings level2 open split|half|stacked`** (default split): when a level 2
  link opens from an opener or a level 1, each SC ring starts as one ring
  (split) or as the pair at half its gap (half), and the pair separates to
  its normal gap during the .3 s glide to the open position.
- `stacked` is the earlier look (the full pair from the first frame). The
  killala preset keeps `stacked`. A level 2 after a level 2 always stays stacked.
- **`//tsc rings level2 start <0-1>`**: the starting gap as a fraction of the
  normal one, for anything between split (0) and stacked (1).

## 0.19.5 unified Test7.5 — Level 3 rings spread open (Lua only)

- **`//tsc rings level3 open spread|pop`** (default spread): a level 3 link
  now shows its three strands from the very first frame, squeezed together at
  half their normal spacing (like the level 2 pair with a third ring between).
  As the rings glide from the previous link's heights to their open positions
  (.3 s), the strands separate to the normal level 3 stack in step with the
  glide. Everything else about the level 3 opening is unchanged: white until
  the window opens, the flicker, the glows.
- `pop` is the earlier look: one white ring for .16 s, then three strands.
  The killala preset keeps `pop`.
- **`//tsc rings level3 start <0-1>`** (default .5): the starting spacing as a
  fraction of the normal stack. 0 starts all three on one height; 1 starts at
  full spacing (glide only).
- Levels 1, 2 and 4 are unchanged.

## 0.19.4 unified Test7.4 — Radiance glow (Lua only)

- **`//tsc radiance glow on|off`** (default off): two white blooms around the
  ground rings, shaped like the MB bloom ring band (`mb bloom center/edge/
  middle/position`). They start clear when Radiance lands, ease in slowly, then
  rush to full brightness at the first ring's flash peak. They hold there, then
  ease down and drop away. If the fade-out is long, they linger through the MB
  window and end at the deadline.
- While they glow they dance in a figure eight: each grows and shrinks
  (`glow dance`) while drifting up and down at twice that speed. The two run a
  quarter cycle apart, so they weave around each other.
- Settings: `glow opacity` (.5), `glow size` (x ring radius, 1.2), `glow rise`
  (fade-in seconds; -1 = from landing), `glow hold` (seconds at peak, .3),
  `glow fall` (fade-out seconds, 1.5), `glow dance` (.08), `glow speed` (cycles
  per second, .4).

## 0.19.3 unified Test7.3 — Umbra vanish ending, black burst centers (Lua only)

- **`//tsc umbra ending vanish`**: at the ending start (with `umbra ending when
  flash`, the moment the rings flash out) the glyph lines on the black disc and
  the MB glyph shimmer to black and are gone. Nothing takes their place, and the
  black disc does not flash. **`vanish time <s>`** (.12) is how long that takes;
  **`vanish shimmer <n>`** (30) is how many flickers per second. Everything else
  carries on as before: black disc, under disc, glyph copies, MB rings and the
  collapse.
- **`//tsc umbra burst center normal|black`** (default normal): MB burst blooms
  on an Umbra link get an opaque black center that blends out into the burst's
  color. The black follows the bloom's own rise and fade, so it doesn't pop.

## 0.19.2 unified Test7.2 — Umbra under disc fades, copies until the end (Lua only)

- **`//tsc umbra under ending fade|shrink`** (default fade): in the Umbra
  collapse the under disc keeps its full size and fades out on the same curve
  and timing as everything else shrinks. `shrink` is the Test7.0 look.
- **`//tsc umbra copies until flash|end`** (default flash): `end` keeps the glyph
  copies coming until the MB deadline instead of stopping at the flash-out. They
  still shrink with the collapse. Pair it with `umbra copies steady on` to keep
  their full speed.

## 0.19.1 unified Test7.1 — Radiance demo and ending, Umbra haze glow, jitter, steady spin (Lua only)

- **`//tsc preview demo radiance`**: five real weaponskills, the Light-side twin
  of `preview demo`. The chain is Fast Blade (Scission), Burning Blade
  (Liquefaction, L1), Flat Blade (Impaction: Fusion, L2), Savage Blade
  (Fragmentation: Light, L3), then Resolution (Lionheart + qualifying Aeonic
  Aftermath: Radiance, L4), on the same clocks. **`//tsc preview mb radiance`**
  adds Fire 12.6 s, Light 23.8 s, Lightning 29.8 s and Light 38.8 s bursts,
  overlapping the next links' introductions and the final ending.
- **`//tsc radiance ending ride on|off`** (default off): in the MB ending
  Radiance's property discs move down with the MB ring. They stay at full
  opacity until the deadline and fade only in the final fade
  (`mb ending fade`).
- **`//tsc radiance ending glyph off|linear|quadratic|cosine|exponential`**
  (default off) and **`ending peak <0-1>`** (1): the floor glyph brightens from
  its normal opacity to the peak in proportion to how far the MB ring has
  descended, shaped by the curve, then fades with the final fade.
- **`//tsc umbra haze style soft|glow`**: glow is black at the center
  (`haze black`, 1) blending to full white at the black disc's middle point
  (its size x `umbra disc position`), then clear at the haze edge (`haze
  edge`, 0). It is drawn as a white disc with a black disc over it.
  **`haze lift <-1..1>`** moves the haze up or down from the MB ring; **`haze order
  over|under`** draws it over (default) or under the black disc.
- **`//tsc umbra disc jitter <0-.5>`** and **`jitter speed <n>`**: the black disc's
  middle point swings back and forth by that much at that many cycles per
  second (0 = still). The glow haze follows it.
- **`//tsc umbra under steady on|off`** and **`umbra copies steady on|off`**: keep the
  under disc or the glyph copies turning at the disc's opening speed, instead
  of slowing with it.
- Defaults and `preset killala` are unchanged.

## 0.19.0 unified Test7.0 — Umbra under disc and haze (Lua only)

- **`//tsc umbra under on|off`** (default off): a second turning property disc
  just below Umbra's black disc, like Radiance's middle disc. Its colors fade
  back and forth between the Gravitation and Distortion looks. It is opaque in
  the center and clear at the edge, so it shows as moving turbulence where the
  black disc thins out. Settings: `under spin <0-6>` (x the black disc's turn, 1),
  `under direction same|reverse`, `under size` (x the black disc, 1),
  `under cycle` (seconds per fade, 4), `under opacity` (.6), `under depth`
  (distance below, .01), `under center|edge` (1, 0).
- **`//tsc umbra haze on|off`** (default off): a white smoke bloom held at the
  MB ring's height for the whole MB window, flickering. Settings: `haze opacity`
  (.3), `haze size` (x the Umbra MB ring, 1.3), `haze flicker` (0 steady to 1
  full buzz, .5), `haze speed` (flicker rate, 1), `haze center|edge` (.6, 0). It
  fades in over .3 s and shrinks away with the collapse (or fades over
  `mb ending` with the collapse off). It follows `umbra mb height disc`.
- `preset killala` keeps both off.

## 0.18.7 unified Test6.9 — Radiance floor glyph: no circle, steady wobble (Lua only)

- **`//tsc radiance glyph circle on|off`** (default on): off draws Radiance's
  still floor MB glyph without the circle around it. It is the same strokes,
  size, height and color, drawn as a flat native 3D glyph (needs the 0.11.0+ DLL;
  older DLLs keep the circle).
- **`//tsc radiance glyph wobble rings|always`** (default rings): `rings` is
  the old behavior, where the glyph rides the ground rings' wobble and settles
  when they do. `always` keeps it wobbling at the opening speed for the whole MB
  window and the exit fade. It is identical to `rings` until the window opens.
- `preset killala` keeps both as before (circle on, wobble rings).

## 0.18.6 unified Test6.8 — Umbra and Radiance without sky rings (Lua only)

- **`//tsc umbra sky off`** and **`//tsc radiance sky off`**: Umbra or Radiance
  draws only the ground set of skillchain rings. A level-4 link opens no new
  window, so there is nothing for a second set to close. The defaults are
  unchanged (`umbra sky same`, `radiance sky bell`), and so is `preset killala`.
- When the link lands, the previous link's sky rings drop onto the ground
  rings over the usual .3 s hand-off instead of vanishing.
- With sky off, the close sequences run over the one set: Umbra's rings flash
  out sooner (no second set to wait for), Radiance's rings close one by one over
  the same `close time`, and `umbra bloom height rings` gives one bloom.

## 0.18.5 unified Test6.7 — awakening disc on every new window (Lua only)

- Every link that leaves a new skillchain window open now plays the same white
  awakening disc as the opener: it expands over the first third of that link's
  wait and fades over the middle third. `awakening size`, `awakening fade` and
  `awakening fade until` apply to it too. A link that closes the chain (no new
  window) plays none.
- If the next link lands while the previous disc is still fading, the old one
  finishes over .3 s instead of popping.
- **`//tsc awakening links on|off`** (default on; `preset killala` = off).
  `awakening off` still removes every awakening disc.

## 0.18.4 unified Test6.6 — converge fade after the deadline, blooms ride the ring

- **`//tsc mb ending fade <0-1>`** (default .4): with `converge`, the ring and
  ground glyph reach the floor at full brightness exactly at the MB deadline,
  then fade out over this many seconds just after it. 0 = go out at the
  deadline (Test6.5). The property discs still fade across the ending itself.
- With `converge`, `mb bloom from ring` blooms now ride the descending ring
  (where a capped glyph sits) through the ending and stay on the floor after
  it. Outside the ending they're unchanged.
- **`//tsc mb ending blooms fade|linger`** (default fade): `linger` lets blooms
  carry on past the deadline and fade out over `mb ending fade` (Test6.6.2; any
  ending style). With converge, `fade` already does this; `linger` matters
  for soft/hard, where `fade` cuts blooms over the last .25 s before it.
- `//tsc mb ending` now goes up to 3 s.

## 0.18.3 unified Test6.5 — converge MB ending (Lua only; DLL stays 0.12.0)

- **`//tsc mb ending style converge`:** over the last `mb ending` seconds
  (default 2) of the MB window the MB ring travels down to the large ground
  glyph (as far as `mb ending drop`, default 1), brightening steadily toward
  white with no flashing, and stays fully visible on the way. The ground
  glyph fades in and whitens beneath it, both on the same eased progress, so
  the ring arrives at its brightest exactly as the glyph reaches full
  strength. Everything goes out at the real MB deadline.
- During converge a burst's rising glyph can't pass the descending ring. A
  glyph that reaches the ring stays at the ring and rides it down instead of
  fading or falling back. Blooms from `mb bloom from ring` start at the ring's
  height at the moment of their burst and fade there; `glyph` blooms follow
  the (capped) glyph.
- **`//tsc mb ending shrink <0-1>`** (default 0, converge only): ring and
  ground glyph shrink toward the property glyph's size as they converge.
- `mb glyph opacity` doesn't dim the converge glyph. The other ending styles
  are unchanged (`soft` is still the default).

## 0.18.2 unified Test6.3 — MB kill freezes (Lua only; DLL stays 0.12.0)

- **MB kill, new default (`kill mb rings freeze`):** `kill mb freeze` (.2 s)
  after the kill the whole animation stops (no turning, breathing, rising).
  Every ring, SC and MB alike, and the property disc(s) flicker in the
  element's color and fade out together over `kill mb fade` (.6 s, flicker
  `kill mb flicker` .6). The MB's own bloom is drawn back in and fades with
  them (`kill mb bloom in|fade`). The glyphs (MB glyph, the disc's own lines)
  grow and fade out with the kill bloom (`kill mb glyphs bloom|fade`).
  `kill mb discs element|own`: discs flicker in the element color or keep
  their own colors. Nothing gathers at the MB ring any more;
  `kill mb rings gather` still gives the Test6.1 look.

## 0.18.1 unified Test6.2 — kill tuning (Lua only; DLL stays 0.12.0)

- **SC kill calmer:** halves flicker less (`kill sc flicker`, .35; 1 = the
  Test6.1 strength), turn less (`kill sc turn` .05) and sag less
  (`kill sc sag` .12). The seam now flickers like the halves
  (`kill seam flicker` 1) and lasts a bit longer (`kill sc seam` .5 s).
- **MB kill:** the SC rings now freeze where they were at the kill and flicker
  out in the element's color over `kill mb fade` (.6 s, flicker strength
  `kill mb flicker` .6); `kill mb rings gather` restores the Test6.1 gathering.
  The second bloom is faster (`kill bloom time` .55 s) and larger
  (`kill bloom size` 1.25 = 1.25 × the MB bloom's own end size), overtaking it.

## 0.18.0 unified Test6.1 — kill animations (new DLL 0.12.0; Skillchains updated)

**New native DLL 0.12.0** (close every FFXI client before replacing
`libs/_TargetSC.dll`). Kill detection lives in the embedded Skillchains engine
(`sc_runtime.lua`, `TargetSC/targetsc_bridge.lua`); the standalone Skillchains
addon is not touched.
- **Detection (embedded engine):** a kill counts only when the weapon skill or the
  magic burst itself was the last thing to hit the target before its "defeats" /
  "falls to the ground" message (within 2 s, same attacker when named). Melee,
  ordinary spells or anything else in between make it a plain death (the normal
  detarget fade).
- **MB kill** (Lua): the SC rings gather into the MB ring height and fade while
  the property disc and glyphs jump there; then everything collapses inward and
  a second bloom in the killing element bursts outward right after the MB's own.
- **SC kill** (DLL 0.12.0): the animation freezes (`kill sc freeze` .2 s after
  the kill), turns ghostly white, a seam flashes along the killing blow (from the
  killer to the target), the MB glyphs and the disc's own lines flash out, and the
  rings and disc fill split into halves that drift apart across the seam with a
  very subtle counterclockwise turn, the sky halves sagging, buzzing out with the
  level-4 flicker. On DLL 0.11.0 the halves cannot drift apart.
- `//tsc kill on|off`, `kill time` (1.6 s), `kill mb gather|mb curve`,
  `kill bloom delay|time|size|opacity`, `kill sc freeze|split|turn|sag|flash|seam|ghost`,
  `kill seam angle`. Previews: `//tsc preview kill mb [element]`,
  `//tsc preview kill sc`.
- DLL 0.12.0 adds `native.shift(east,north)` (sideways offset for the pieces
  that follow) and `native.line(...)` (straight lines).

## 0.17.0 unified Test6.0 — Umbra collapse ending, glyph lift

Lua-only (`//lua reload TargetSC`; DLL 0.11.0 from Test5.7).
- **Collapse** (`umbra collapse on|off`, default on): over the last
  `umbra collapse time` seconds (same = the MB ending, 2 s) everything Umbra
  shrinks toward the center, radius × (1 − t^curve), from a very slow start to a
  quick whoosh, gone at the MB deadline. `umbra collapse curve <1-10>` (4; higher
  = slower start, sharper whoosh). The MB ring no longer sinks (it keeps its
  three flashes while it shrinks); the black disc stays opaque to the end.
- **Glyph lift** (`umbra glyph lift <0-0.2|same>`, .004): the floor glyph always
  sits that far above the black disc, including on bursts; `same` = it rises on
  bursts as before; 0 = exactly at the disc's height.

## 0.16.2 unified Test5.9 — longer Umbra swallow

Lua-only. `umbra ending time` now goes up to 12 s, `umbra sink time` up to 10 s
and `umbra stand time` up to 8 s. The real MB deadline always caps the ending:
one that would run longer is squeezed to finish exactly there (so
`ending when open` + `ending time 10` lasts the whole Umbra window).

## 0.16.1 unified Test5.8 — Umbra swallow from the opening, white glyph, MB ring height

Lua-only (`//lua reload TargetSC`; needs DLL 0.11.0 from Test5.7).
- `umbra ending when open`: the ending starts with Umbra's opening and runs
  for `umbra ending time` seconds.
- The swallowed / gyro'd glyph (and Umbra's flat disc glyph) is pure white
  (`umbra lines color white|cream`, default white).
- After its ending the glyph stays gone (it no longer comes back flat).
- `umbra mb height ring|disc`: Umbra's MB ring at its usual height or exactly
  at the black disc's plane.

## 0.16.0 unified Test5.7 — Umbra endings (new DLL 0.11.0), Umbra controls

**New native DLL 0.11.0** (close every FFXI client before replacing
`libs/_TargetSC.dll`). Adds `native.glyph`: the property glyph drawn in 3D.
- **Umbra endings** for the disc's own glyph (`umbra ending off|gyro|swallow`,
  default off), during the MB ending (`ending when mb`) or from the flash-out for
  `ending time` s (`ending when flash`):
  - **gyro:** the glyph stands upright over `gyro rise` (.4 s) and spins about the
    vertical axis at `gyro speed` turns/s (1.5), tracing a sphere around the disc;
    it shrinks away over the last `gyro shrink` share (.5). `gyro below half` cuts
    the lower dome at the disc.
  - **swallow:** each of the 24 segments turns up to vertical about its own
    midpoint over `stand time` (.5 s), midpoints at `swallow lift` × half the
    longest segment; over the last `sink time` (1 s) they sink into the black disc,
    accelerating and pulled inward (`swallow pull` .3), cut off at its surface,
    staggered (`swallow stagger` .5, `swallow order outer|inner|together`).
- `umbra lines size <x|same>` (the disc glyph sized × the Umbra MB ring, like the
  floor glyph) and `umbra lines opacity <0-1|same>`.
- `umbra disc inner|middle|outer|position`: Umbra-only disc shape.
- `umbra disc steady on|off` (default on): the black disc holds its opacity
  through the window-opening and burst flashes (it used to dip toward mb overall).
- `umbra core <0-1|same>` (ring cores' direct opacity) and `umbra flicker <0-1>`
  (how deep the level-4 flicker dips them, .28).

## 0.15.6 unified Test5.6 — Umbra spin, sky rings, two blooms, floor glyph, glyph copies

Lua-only (`//lua reload TargetSC`).
- `//tsc umbra spin <0-6|same>`: Umbra's own level-4 spin (the shared
  `discs speed level4` stops at 4).
- `umbra sky same|bell`: Umbra's sky rings keep the ground rings' size (default).
- `umbra bloom height rings` (new default): one flash-out bloom at each SC ring
  height; `ground|disc|mb` still give one.
- **Floor glyph** (`umbra glyph breath|same`): breathes at rest, turns with the
  disc (`glyph spin`, 1), sits at the black disc's exact height and is sized like
  the Umbra MB ring (`glyph size` multiplies that). `glyph opacity` (the breath's
  peak; same = mb overall) and `glyph over on|off` (draw it over the disc; off
  = same plane, the opaque disc covers it).
- **Glyph copies** (`umbra copies on|off`): a new copy every `copies every` s
  (.6) through the opening until the flash-out, each growing from the floor
  glyph's size to `copies size` (1.6x) and fading over `copies life` (1.2 s),
  spinning with the disc (`copies spin`, 1), `copies depth` (.004) under the disc,
  `copies opacity` (.5).

## 0.15.5 unified Test5.5 — Radiance three-disc stack

Lua-only (`//lua reload TargetSC`). Radiance's disc becomes the top of a
stack of three (`radiance stack on|off`, default on): a white bottom disc
(`radiance bottom opacity` .6, `bottom size` 1), a middle disc crossfading the
Fusion and Fragmentation looks (`middle opacity` .5, `middle size` 1,
`middle cycle` 4 s, `middle spin` 1 = the level-4 disc turn), then the existing
white disc on top. Opacities are direct (not scaled by the overall opacity);
sizes multiply the level-4 disc size; all three share the `discs level4` shape.
`radiance stack height` moves all three, `stack spacing` (.01) sets the gaps.

## 0.15.4 unified Test5.4 — level-4 open time, Umbra bloom and MB ring, Radiance glyph

Lua-only (`//lua reload TargetSC`).
- `//tsc radiance open time <0-8|same>` / `umbra open time`: the visual length
  of the level-4 opening (same = the game's timing, about 3 s). MB timing is
  unchanged.
- **Umbra flash-out bloom** (`umbra after bloom|smoke|off`, default bloom): one
  ring-shaped black bloom where the rings flashed out, shaped by the MB bloom's
  `opacity` center/middle/edge, `middle`, `ease` and `fade`; its own
  `umbra bloom opacity` (.6), `time` (2.5 s), `size` (start, in SC ring radii, 1),
  `growth` (-1..2: below 0 shrinks inward, 0 stays, above 0 grows; -.5) and
  `height ground|disc|mb`.
- **Umbra MB ring** (`umbra mb pulse|classic`): white pulses in the ending's
  rhythm for the whole window, lined up so they flow straight into the real
  ending; it only sinks in the ending. `umbra mb strength <0-1>`, `umbra mb size`.
- `umbra disc size <0.2-10|same>`: Umbra's disc on its own, far past the shared
  level-4 size (a black hole around everyone's feet).
- **Radiance:** the disc's own glyph lines are hidden (`radiance disc lines
  on|off`); the large MB glyph breathes at rest and never turns
  (`radiance glyph breath|same`), with `glyph size`, `glyph opacity` (the breath's
  peak, replacing mb overall/idle) and `glyph buzz on|off` (moves with the rings).

## 0.15.3 unified Test5.3 — preview umbra

`//tsc preview umbra` now plays a Darkness window about to close, closed by
Umbra at 1.2 s, then the full Umbra animation (ends 11.2 s). The old four-link
demo is `//tsc preview demo` (or `preview full`). Lua-only.

## 0.15.2 unified Test5.2 — Radiance and Umbra ring looks, level-4 opacity

Lua-only (`//lua reload TargetSC`). All of it is adjustable; `preset killala`
restores the old looks.
- **Opacity overrides:** `//tsc radiance opacity <0-1|same>` / `umbra opacity`
  replace the overall `opacity` for that skillchain's rings, glows and disc
  lines; `radiance disc opacity` / `umbra disc opacity` set the disc fill
  directly (`umbra disc opacity 1` = total black).
- **Radiance:** rings keep their opening white (`radiance look open|classic`),
  then close one at a time over `radiance close time` (3 s): lower set first,
  inner to outer (`radiance order lower|upper|together`, `direction inner|outer`).
  Each glow flashes (`flash`, 1.5) and goes out `lead` s (.2) before its ring
  fades over `fade` s (.5). A bright patch travels around each glow from the far
  side to the near side and back, staggered per ring (`radiance shimmer <0-1>`
  .6, `shimmer time` 2 s, `shimmer stagger` .12, `shimmer angle` to aim it,
  `shimmer when close|all`, `shimmer mb on|off` for the MB ring).
- **Umbra:** black cores with a white glow from the opening (`umbra look`,
  `umbra glow white|violet`); after `umbra close time` (3 s) each ring flashes
  white and vanishes, upper set first, outer to inner, `gap` (.12 s) apart
  (`flash` .6, `flash time` .08); its glow stays as faint black smoke that
  dissipates in place (`smoke` 1.5 s, `smoke opacity` .5, `smoke spread` .05).

## 0.15.1 unified Test5.1 — Radiance MB ring; level-4 disc controls

Lua-only (`//lua reload TargetSC`; DLL 0.10.0 needed for the middle point).
- The Radiance MB ring now looks exactly like a middle ring of level-3 Light
  (white core, lit side, turning with the disc, colored inner glow cycling
  Fire/Wind/Thunder/Light), at the MB ring's place and size, with a full-strength
  glow that shifts fast. `//tsc mb radiance light|classic` (default light),
  `mb radiance glow <0-3>` (3), `mb radiance cycle <0.05-8>` (.4 s per shift).
  The SC rings keep `rings light glow`/`cycle`.
- Radiance/Umbra property disc: `//tsc discs level4 inner|middle|outer <0-1|same>`,
  `position <0.05-0.95>` (where the middle point sits), `size <0.2-3|same>`
  (fill and lines), `height <-0.2-0.5>`. `same` = the normal `discs` setting;
  `middle same` = no middle point. Defaults change nothing.

## 0.15.0 unified Test5.0 — target handoff fades

Lua-only (`//lua reload TargetSC`; DLL 0.10.0 unchanged). When you untarget an
enemy or it dies normally, its animation keeps running exactly as normal and
dims away from the first moment. Switching straight to an enemy that has its
own resonance uses a quick fade out, then the new one fades in. (The DLL draws
one target per frame, so this is a hand-off, not a crossfade.)
- `//tsc detarget time <0-3>` (default 1 s; 0 = instant like before).
- `//tsc switch out <0-1>` (default .25 s) and `//tsc switch in <0-1>` (.35 s),
  used only when the new enemy has resonance; otherwise the old one takes the
  full detarget time.
- Re-targeting an enemy while it fades brightens it back from where it was.
- `//tsc preview off` now dims away like an untarget.
- `//tsc preview switch [preview]` lends the preview to the first two targets
  you pick (enemies, or yourself) so you can try hand-offs; a third enemy stays
  plain. Default preview: the four-link MB demo.
- Cutscenes, zoning, logout, a despawned enemy or a recycled index still cut
  out immediately. `preset killala` restores instant.

## 0.14.9 unified Test4.9 — MB burst bloom

**New native DLL 0.10.0** (close every FFXI client before replacing
`libs/_TargetSC.dll`). Each confirmed magic burst now releases a bloom: an
element-colored disc, white-hot at the strike and whiter at its center, that
grows outward from the MB ring and fades. Sizes are in MB ring radii.
- `//tsc mb bloom [on|off]` (default on; `preset killala` turns it off).
- `//tsc mb bloom from ring|disc|glyph [to ring|disc|glyph|same]` — start at
  the MB ring (default), the property disc or the risen glyph; optionally
  rise or sink to another height while it grows.
- `//tsc mb bloom size <start> [end]` (default .3 → 1.5), `time <0.2-4>` (1 s),
  `ease <0.5-6>` (2.5: fast burst, slow spread), `fade <0.3-6>` (1.5).
- `//tsc mb bloom opacity <center> [middle] [edge]` (default .7 .35 0) and
  `middle <0.1-0.9>` (where the middle point sits, default .5). The middle
  point needs DLL 0.10.0; with 0.9.0 the bloom uses center and edge only.
- `//tsc mb bloom flash <0-1>` (white-hot start, .6), `core <0-1>` (center
  whiteness, .5).
- `//tsc mb bloom lines <0-4>` (copies of the glyph lines growing outward,
  default 0 = off), `lines opacity|delay|size` (.6 / .12 s / 1.8).
- Previews: `//tsc preview mb light` (Fusion nearly closed takes a Fire MB,
  Light opens, Light MB, Wind MB as the ending begins) and
  `//tsc preview mb dark` (Darkness: Ice then Dark MBs; Umbra late in the
  window; Ice, Earth, then Dark exactly as the ending begins).
- DLL 0.10.0 also allows 16 discs per frame (was 8) so overlapping blooms fit.

## 0.14.8 unified Test4.8 — large glyph fades at its risen height

Lua-only. After a burst the large breathing glyph now stays at its risen
height and fades away (instead of falling back); at the floor it shows only
the flash when an MB window opens.
- `//tsc mb glyph after fade|fall` (default fade).
- `//tsc mb glyph rest hidden|breath` (default hidden).

## 0.14.7 unified Test4.7 — Light glows wait for the window; matching MB ring

Lua-only. Level 3 Light's colored inner glows stay off until the window
opens, then rise to `rings light glow`; its MB ring now looks like the lowest
skillchain ring (white, lit side, turning with it).
- `//tsc rings light opening off|on` (default off).
- `//tsc rings light mb match|white` (default match).

## 0.14.6 unified Test4.6 — level 3 Light: white strands, colored inner glows

Lua-only. Light's level 3 rings are all white; the four inner rings' glows
carry Fire, Wind, Lightning and Light, slowly moving down; its MB ring is
white. Darkness keeps the four-color look.
- `//tsc rings light white|elements|classic` (default white).
- `//tsc rings light cycle <0.5-30>` — seconds per step (default 4).
- `//tsc rings light glow <0-3>` — colored glow strength (default 1).

## 0.14.5 unified Test4.5 — level 3 Light/Darkness rings

Lua-only. Level 3 Light/Darkness links now show white (or black) top and
bottom strands with the four element colors around the middle strand, and
the MB ring cycles through those four colors.
- `//tsc rings level2 open split|half|stacked` (default split), `rings level2 start <0-1>` (default 0).
- `//tsc rings level3 open spread|pop` (default spread), `rings level3 start <0-1>` (default .5).
- `//tsc rings level4 open collapse|pop` (default collapse), `rings level4 collapse ground|mb|into` (into), `rings level4 expand ground|mb` (mb), `rings level4 collapse time` (.12), `expand time` (-1), `ease` (6), `gap` (.03), `spacing` (.075).
- `//tsc rings lightdark classic|elements` (default elements).
- `//tsc rings lightdark spin <-2-2>` — middle strand turn rate (default 1).
- `//tsc rings lightdark tint gold|white` — Light's glow color (default white).
- `//tsc rings lightdark cycle <0.25-6>` — MB ring color cycle speed (default 2).

## 0.14.4 unified Test4.4 — link disc controls and Light/Darkness look

Lua-only. For skillchain links (all levels):
- `//tsc discs fade <inner 0-1> <outer 0-1>` — fill opacity at center/edge (default 1 1).
- `//tsc discs size <0.2-2>` — fill size (default 1).
- `//tsc discs size lines <0.2-2>` — glyph lines / upper sigil size (default 1).
- `//tsc discs lightdark classic|elements` — Light/Darkness discs with a white
  or black center blending out to their four element colors (default classic).

## 0.14.3 unified Test4.3 — optional world frame cadence

Lua-only. `//tsc frames classic|even|full` (default classic, unchanged):
`even` keeps 30 updates a second but evenly spaced (same cost); `full`
updates every game frame (more CPU). Not reset by visual presets.

## 0.14.2 unified Test4.2 — opener discs outline

Lua-only. `//tsc opener discs outline <0-1>|same` sets the glyph line opacity
on opener property discs only; `same` (default) follows `discs outline`.

## 0.14.1 unified Test4.1 — opener spin slowdown and minimum

Lua-only over Test4.0 (keep its 0.9.0 DLL). Openers now keep turning through
their window instead of slowing to a stop.
- `//tsc opener spin slowdown <0-4>` — 0 never slows; 1 even (default); 3 was the old curve.
- `//tsc opener spin minimum <0-4>` — speed it eases toward (default .5).

## 0.14.0 unified Test4.0 — opener sections

**New DLL (0.9.0): close all clients before installing.** Opener properties
now share the circle: one property leaves a 90° gap, two leave 60° gaps,
three leave 30° gaps. Each element is its own arc, stacked in height.
Two-element arcs trail into each other's color; Light and Darkness show four
arcs with white or black heads trailing into their four elements.
- `//tsc opener spacing <0-0.2>` — height between stacked arcs (default .035).
- `//tsc opener layout sections|rings` — `rings` is the previous look.

## 0.13.9 unified Test3.9 — previews on yourself

Lua-only over Test3.8 (keep its 0.8.0 DLL). Previews now draw on your own
character when you target yourself or have nothing targeted, or with
`//tsc preview self [scenario]` (e.g. `//tsc preview self mb`). Live
skillchains still only draw on enemies.

## 0.13.8 unified Test3.8 — opener arc fade

**New DLL (0.8.0): close all clients before installing.** Each opener arc now
stays bright at the end facing its spin and fades toward its tip, with the
dark glow band following.
- `//tsc opener fade <0-1>` — how far the tip fades (0 even; default .6).
- `//tsc opener fade length <0.1-1>` — how much of the arc fades (default 1).
- `//tsc opener fade curve <0.5-3>` — 1 even; above 1 holds brightness longer.
- `//tsc opener fade lead|trail` — which end stays bright (default lead).
- `//tsc opener fade glow <0-1>` — how closely the glow band follows (default 1).

## 0.13.7 unified Test3.7 — awakening fade until

Lua-only over Test3.5/3.6 (keep the 0.7.0 DLL). Choose when the white opening
disc finishes fading: `//tsc awakening fade until default|open|close|<1-9>`.
- `default` — as before (two-thirds of the wait).
- `open` (or `window`) — exactly as the window opens.
- `close` — at the end of the opener's window.
- `1`–`9` — that many seconds after the window opens (never past its end).
A link landing while it is still visible fades it out over 0.3 s.

## 0.13.6 unified Test3.6 — opener property-disc fade and size

Lua-only over Test3.5 (keep its 0.7.0 DLL). During the opener only, the
property discs' colored fill can fade from center to edge and be resized;
their glyph lines stay as they are.
- `//tsc opener discs fade <inner 0-1> <outer 0-1>` — 1 1 = unchanged.
- `//tsc opener discs size <0.2-2>` — 1 = current size.

## 0.13.5 unified Test3.5 — awakening disc fade and size

**New DLL (0.7.0): close all clients before installing.** The white disc at
the start of a skillchain now keeps its opacity in the center and fades to
transparent at the edge.
- `//tsc awakening fade <inner 0-1> [outer 0-1]` — center and edge opacity as
  multipliers of the current one; outer defaults to 0 (default `1 0`).
- `//tsc awakening size <0.1-3>` — 1 is the previous size.

## 0.13.4 unified Test3.4 — smoother MB burst glows

Lua-only. The elemental glows on the two glyphs during a confirmed MB now
have a lit side (following `rings blend`) and turn a little faster than their
glyphs. `//tsc mb glow shade <0-1>` (default .5), `//tsc mb glow spin <-2-2>`
turns/sec added (default .5), `//tsc mb glow flicker <0-1>` (1 original,
0 steady), `//tsc mb glow width <0.2-2>` (default 1).

## 0.13.3 unified Test3.3 — firm blend option

Lua-only. `//tsc rings blend firm` and `//tsc discs blend firm`: each color
holds through its own side and the fade is concentrated where they meet.
`gradient` is the even fade; `split` the old halves.

## 0.13.2 unified Test3.2 — rings turn with the disc, lit side, MB ring settles

Lua-only over Test3.1 (no DLL change; `//lua reload TargetSC` is enough if
Test3.1's DLL is installed). SC rings at every level now turn with the
property disc at each stage's speed, easing to `discs minimum`, with a soft
brighter side so the turning shows. During the closing pulses the MB ring
settles onto the large glyph.
- `//tsc rings spin disc|classic`, `//tsc rings shade <0-1>` (default .25),
  `//tsc rings glow spin <0-4>` (try 2), `//tsc mb ending drop <0-1>` (default 1).
- Level 4 rings follow `discs speed level4` (default 0, so they stay still).

## 0.13.1 unified Test3.1 — HUD freeze fix and gradient SC rings

Fixes the Test3 HUD countdown pausing after a new skillchain or MB. Multi-color
SC rings (ground, sky and their glow) now blend smoothly like the discs;
opener rings stay two-part around their gaps. `//tsc rings blend gradient|split`.
Replace the DLL with all clients closed (as in Test3).

## 0.13.0 unified Test3 — MB glyph rise, gradient discs, smooth SC opening

**Private test build.** Install over Test2 (keep `TargetSC/data/`). This batch
includes a **new native DLL (0.6.0)**: close every FFXI client before
replacing `TargetSC/libs/_TargetSC.dll`. If you only reload Lua with the old
DLL still loaded, everything works except that gradients fall back to a
four-step approximation.

What changed, and the commands to tune or undo each:

- **Large glyph on a confirmed MB** now rises to just above the MB ring,
  stays **white**, and falls back at the same time as the lifted property
  trace. Another MB while it is up keeps it up (no dip) and restarts the hold.
  - `//tsc mb glyph height <0-2>` — 1 = MB ring height, default 1.1; 0 = old rise.
  - `//tsc mb glyph opacity <0-1>` — opacity of the confirmed-MB response glyph only (its strike, rise and fade); 1 = unchanged (default), 0.5 = half, 0 = hidden. Ring, discs, glow and the window flashes are unaffected.
  - `//tsc mb glyph tint <0-1>` — 0 white (default), 1 old elemental tint.
  - `//tsc mb glyph rise <0-1>` — seconds to rise (default .15); 0 = instant.
- **Quieter new-window flash** on the large glyph:
  `//tsc mb intro glyph <0-1>` (default .5) and `//tsc mb intro disc <0-1>`
  for the small property disc (default 1, unchanged).
- **Two-element discs** (e.g. Fusion, Distortion) are now a smooth gradient:
  `//tsc discs blend gradient|split`.
- **Presets:** `//tsc preset default|killala|discson|discsoff|vivid|gentle|legacy`.
  `default` is the Test3 look; `killala` is the exact pre-Test3 look (your
  Killala profile, which is also identical to Cioara's saved settings).
  `//tsc opener preset original|gap|black|muted|combined|quiet` and
  `//tsc sc glow preset balanced|capforward` are unchanged.
- **SC HUD opening sweep** now draws every game frame while it animates
  (30 Hz otherwise, on an even cadence): `//tsc sc smooth on|off`.
- **SC HUD position preset:** `//tsc sc positions default|cioara` moves the SC
  bar, MB ribbon and learning panel (positions and widths only).

## 0.12.1 unified Test2 — target-specific AoE and helper-only HUD

**Test2 is a private regression build, not a public release.** It fixes the
Skillchains combat handler's first-target/first-action assumption. A successful
Uriel Blade by Valaineral can now create elemental resonance on *each*
successfully hit enemy, even after switching targets. Shining Strike performed
by another player/party member, such as Myrr, remains supported; a missed
hit must not falsely open a window. Confirmed skillchain effects take
priority over ordinary hit reports from the same target. Combat timings,
property data, native renderer and bell visuals have not been altered.

For only the 3D rings and learning helper, use:
```text
//tsc sc mode learn
//tsc sc display off
```
Restore both countdown ribbons with `//tsc sc display both`.
The learning box is displayed during an available continuation window,
independently of ribbon visibility.

To diagnose a still-missing weapon skill, use `//tsc sc trace on` and observe
the next Valaineral or Myrr action on Cioara's client. Then use
`//tsc sc trace off`. Tracing is **off by default** and prints actor, target,
message, recognized action and reason when no opener was recorded.

Preserve `TargetSC/data/` (including imported Skillchains settings).
The separate original Skillchains addon should remain unloaded when running
this unified Test2 build. See TESTING.md for verification and live requests.

## 0.12.0 unified Test1 — one-folder integration (experimental)

**This is the first merger test, not a validated public release.** The original
Skillchains combat engine, SC/MB bars and learning UI now load *inside* TargetSC.
The bell receives the unchanged Skillchains bridge-v1 events through a local Lua
callback rather than a second Windower addon. Native DLL 0.5.0 and its visuals
remain unchanged.

Install the complete integrated `TargetSC/` folder and **unload the old standalone
Skillchains addon before testing**. Close all FFXI clients when replacing
`_TargetSC.dll`. Back up both previous `data/` folders; never delete them.
TargetSC retains its normal `data/settings.xml`. The first load copies a
previous `Skillchains/data/settings.xml`, if available and the destination
doesn't exist, to `TargetSC/data/skillchains-settings.xml`. HUD settings use that
separate file. The original is never altered.

Commands: `//tsc status`, `//tsc preview demo`, `//tsc sc help`,
`//tsc sc status`, `//tsc sc edit on`, and `//tsc sc demo`.
For this test `//sc` is **not** registered as a direct alias; existing SC
commands are nested under `//tsc sc` to avoid collisions. The SC-only HUD
`//tsc sc demo` and bell `//tsc preview demo` remain independently timed.

If the native renderer fails to initialize, the embedded HUD/combat engine
still loads. The combat/MB clock model (including the provisional 10-second MB
deadline) is unchanged. Do not interpret host tests as proof of live behavior.

See [INTEGRATION.md](INTEGRATION.md) and [TESTING.md](TESTING.md).

## 0.11.1 Test11.1 — white breathing glyph restored

The large glyph's ordinary breathing outline is white again at every level. The level-two MB ring still cycles its property colors; confirmed MBs still tint the glyph in their element and run the existing bloom/return. Killala defaults, breathing opacity, rotation and all other motion controls are preserved.

Merge **TargetSC-0.11.1-Test11.1-White-Breath-Lua-Patch.zip** into Windower/addons, preserve TargetSC/data/, then `//lua reload TargetSC`. Cumulative Lua-only patch; native 0.5.0 stays installed. Use `//tsc preview demo` and inspect Gravitation at 17–24 seconds, then `//tsc preview mb` to compare elemental responses. Host verification is separate from live FFXI acceptance.

## 0.11.0 Test11 — Killala defaults, layered MB bloom and signed SC descent

Merge **TargetSC-0.11.0-Test11-Bloom-Descent-Lua-Patch.zip** into Windower/addons, preserve TargetSC/data/, then `//lua reload TargetSC`. Cumulative Lua-only patch over Test5–10.1; native 0.5.0 and latest Skillchains Animation8.8 are unchanged. Existing saved settings are preserved. `//tsc preset default` deliberately resets all visual values to the effective global + Killala profile in **settings(20261022-164147).xml**, including display both, global opacity .27, height .66, ground height .3 plus lift .04, trace opacity .6, disc slowdown 3, speeds opener/L1/L2/L3/L4 = 4/2/3/4/0 at multiplier .1, MB master .66, idle .1 × gain 3, MB duration .9, hold .6, return 2, ending soft/2s, introduction one flash/.6s, rise .01, expansion 0, property lift .3 and shimmer 1. No personal XML is modified or included.

On a confirmed MB, the existing large breathing glyph immediately reaches its full configured **mb expand** and **mb rise** offsets, holds alongside the small trace, then contracts and settles along the same quintic return. It keeps its underlying opacity breath and reverse rotation; the burst brightening and elemental color blend return to that continuing breath instead of fading the glyph away and recovering later. Positive mb burst keeps a full initial strike and shapes the return strength; 0 disables the large-glyph strike. Further bursts immediately re-strike the full configured peak. The large glyph remains independent of mb floor, which can disable the small trace response. Master/effects settings and real-window endings still apply; classic style retains its earlier rising/fading comparison.

Shared hold = maximum of **mb hold** and **37.5% of mb duration** (the ring's hit-flash interval), followed by **mb return** seconds. Killala's defaults therefore hold .6s and return over 2s. Expansion 0 is faithfully preserved: to see a size bloom, try `//tsc mb expand 0.2`; `//tsc mb rise 0.01` remains the saved lift fraction of calculated effect height. `mb lift` remains the separate small-trace world-space offset. The MB ring stays vertically steady.

`//tsc sky descent <-4..4>` shapes only the SC pair's descent after the existing top hold. **0 preserves the exact previous curve**; positive values move farther early then slow toward the close, negative values linger higher early then accelerate. Try `//tsc sky descent 1`, `2`, `-1`, and `0`. No hold, deadline, color timing, disc spin or vibration clock is changed. The sky radius continues following actual separation through the existing bell profile, so a faster initial descent also brings its wide bell radius inward sooner. Closed level-four results have no continuation descent and retain their terminal animation. MB-only mode hides the SC pair as before.

For normalized post-hold time t, the new control k remaps time to 1−(1−t)^(1+k) when k>0, t^(1−k) when k<0, or t when k=0. The previous held smoothstep (or no-hold linear curve) then uses that time. Both endpoints remain exact, including shortened source windows. New control defaults to 0.

Use `//tsc preview mb` to compare overlapping bursts and property changes; use `//tsc preview demo` with display both/sc to inspect descent. Host simulations are not live FFXI visual acceptance.

## 0.10.1 Test10.1 — vertically steady MB ring

The MB ring now stays at a fixed height in both `display mb` and `display both`, including during property changes and confirmed MBs. `mb position` interpolates between the nominal property plane (`discs height + .006`) and nominal floor-ring anchor (`ground height + ground lift`), without inheriting vibration, SC descent, transition blending or the property trace's burst lift. The same plane is used at all levels, so terminal properties do not cause a small height jump. The property disc keeps its existing wobble and MB lift/return; the large glyph retains its resting height and burst rise. Ring breathing, colors, flashes and endings remain intact. No new setting or opacity-default change.

Merge **TargetSC-0.10.1-Test10.1-Steady-MB-Lua-Patch.zip** into Windower/addons, preserve `TargetSC/data/`, then `//lua reload TargetSC`. Cumulative Lua-only patch; native 0.5.0 and Skillchains remain unchanged. Try `//tsc preview mb` in `display mb` or `display both`. Live visual acceptance pending.

## 0.10.0 Test10 — expressive MB clapper and four-link MB demo

Merge **TargetSC-0.10.0-Test10-Clapper-MB-Lua-Patch.zip** into Windower/addons, preserving TargetSC/data/, then `//lua reload TargetSC`. This is cumulative from Test5 through Test9; native 0.5.0 stays installed. No DLL replacement or game restart. Saved tuning is preserved; do not use a reset preset unless wanted. The paired full install includes the latest unchanged Skillchains Animation8.8.

Select a living enemy and run **`//tsc preview mb`**. It reuses the original Fast Blade → Gust Slash → Nightmare Scythe → Rudra's Storm → Entropy/Anguta demo at 0/9/17/24/30 seconds. Four successful links receive Wind at 12.6s, Earth at 23.8s, Water at 29.8s, and Dark at 38.8s. Earth and Water intentionally precede the next link by .2s; watch the release meet the next window's white flash. Ends at 40s. These are local visuals only, without game actions or source events. `//tsc preview demo` still runs without bursts; `//tsc preview off` returns to live state.

The new default `clapper` presentation lowers the MB ring halfway between the property trace and floor ring. Both MB shapes have a radius halfway between the property disc and main ring: .89R ordinarily and .96R at level four. The main rings gain .04 world units of clearance independently of the saved ground height. The breathing glyph keeps its low resting anchor, slowly turns backward at .025 turns/second, and shares its breathing phase with the MB ring. Level-two MB colors travel smoothly between both elements. Breathing never fully vanishes during ordinary idle: default trough 35% of peak; large-glyph peak is existing mb idle × gain 5 (default .30 before the master).

A confirmed MB immediately strikes both glyphs and the property fill in its element color, peaking at mb overall. The property trace immediately lifts .12 world units; fill remains anchored. A damped shimmer reinforces the strike. After the MB ring flash (37.5% of mb duration, or mb hold if longer), a quintic smootherstep returns trace height, trace color and fill/trace opacity together over .85s. The large glyph keeps the existing rise/expand settings; its positive burst setting shapes the release tail while the initial strike reaches the master. Existing terminal black/white-gold traces return as they settle. Closing flashes still win at the real MB deadline; SC-only mode keeps its prior fading/spinning behavior.

| Command | Default / purpose |
| --- | --- |
| `//tsc mb style clapper` | New arrangement; `classic` compares with Test9 |
| `//tsc ground lift 0.04` | Extra main-ring clearance, 0–.3; 0 restores saved ground height |
| `//tsc mb position 0.5` | Height between property trace (0) and floor ring (1) |
| `//tsc mb size 0.5` | Radius between property disc (0) and main ring (1) |
| `//tsc mb spin 0.025` | Reverse breathing-glyph turns/second, 0–.2 |
| `//tsc mb breath min 0.35` | Idle breathing trough fraction, 0–1 |
| `//tsc mb breath gain 5` | Large-glyph idle gain, 0–8; preserves saved mb idle |
| `//tsc mb lift 0.12` | Immediate property-trace lift, 0–1 |
| `//tsc mb hold 0.12` | Minimum strike hold, 0–.6 seconds |
| `//tsc mb return 0.85` | Property return duration, .1–2 seconds |
| `//tsc mb shimmer 1` | Damped strike glow strength, 0–2; 0 removes it |
| `//tsc mb overall 1` | Master MB opacity, 0–1; property baseline keeps its own alpha |

For a quieter comparison, try lift .04, shimmer .25 and breath gain 2. To restore the previous layout and ring height, use mb style classic and ground lift 0. Existing mb period, duration, effects, floor, ring, rise, expand and ending controls remain available; duration affects the rising release/ring, while return separately controls property settling. All effects remain bounded to the real source window; none extends combat timing. New appearances require in-game acceptance.

## 0.9.0 Test9 — terminal stars and MB introductions

Merge the Lua patch's TargetSC/ folder into Windower/addons, preserve data/,
then `//lua reload TargetSC`. Keep native 0.5.0 and your installed Skillchains.
Saved settings stay intact; the latest paired Animation8.7 HUD is preserved.

Umbra: white-gold star over black. Radiance: black star over white. Both use
our existing traced design, enlarged to just below the breathing glyph's size,
with the trace lifted slightly above a separate fill disc. Existing disc
opacity/outline and style controls still apply.

Each fresh MB window announces its property with synchronized white flashes
on the large glyph, property disc and middle ring, bounded by mb overall.
Normal breathing opacity and all Test8 timing controls stay unchanged.
Reload/sync snapshots do not replay the announcement.

- `//tsc mb intro 0.24`: total white introduction duration; 0 disables.
- `//tsc mb intro flashes 2`: two quick flashes; 1 selects a single flash.
- `//tsc preview Radiance 4` or `//tsc preview Umbra 4`: inspect terminal designs.
- `//tsc preview demo`: inspect introductions through the full Umbra sequence.

## 0.8.0 Test8 — the last animation pass for now

Merge the Lua patch's TargetSC/ folder into Windower/addons, preserve data/,
then `//lua reload TargetSC`. Keep native 0.5.0 and your installed Skillchains.
Your saved stage speeds and tuning stay intact; no preset reset is required.

- `//tsc discs minimum 0.5`: MB-enabled floor-disc minimum before global speed.
  At speed .1 this is one turn per 20 seconds. Stage 0 remains stationary.
- `//tsc mb opacity 0.39`: middle-ring starting strength, increasing toward 1.
- `//tsc mb overall 1`: MB master opacity, including full-strength white flashes.
- `//tsc mb ending style soft`: strong/half/strong smooth white pulses.
  Other choices: hard (three on/off flashes), both (soft then hard), converge
  (ring descends and brightens onto the emerging ground glyph), off.
- `//tsc mb ending 0.9`: total ending duration; useful for inspecting both styles.
- `//tsc sky hold 0.5`: hold full nominal bell span after color settles;
  0 restores immediate descent. Rings still meet at the original deadline.

With display both or mb, the regular property glyph stays at configured opacity
until the closing interval, then fades gently under the synchronized larger-glyph
and middle-ring white flashes. Display sc retains its earlier disc behavior.
Selected endings finish dark at the MB deadline, even following a late burst.
All settings remain available whenever you want to return to this.

## 0.7.0 Test7 — bell taper and separate SC/MB display

Merge the Lua patch's TargetSC/ folder into Windower/addons, preserve data/,
then `//lua reload TargetSC`. Native 0.5.0 stays installed.

- `//tsc sky cutoff 0.55`: reach floor-ring size 55% of the way down.
- `//tsc sky curve 2`: stronger values narrow earlier; range 1–8.
- `//tsc display sc|mb|both|off`: select continuation and MB layers (modern motion).
- `//tsc mb duration 1.2`: confirmed-burst response seconds, not window length.
- `//tsc mb effects 1`: overall MB animation opacity; `mb opacity` controls the middle ring.
- `//tsc mb ending 0.6`: seconds for three decreasing white deadline flashes.

The middle MB ring grows more opaque toward the deadline; it and the breathing
glyph flash out together. The opener expansion is plain white fill. Normal
floor glyphs keep their property colors. SC closing rings fade while stationary.
New resettable defaults reflect Killala's supplied profile; saved settings stay
intact unless you deliberately run `//tsc preset default`.

## 0.6.0 Test6 — bell shape, breathing glyph and confirmed MB response

Lua-only patch for Test5: merge TargetSC/, preserve data/, then
`//lua reload TargetSC`. Native DLL remains 0.5.0; Lua reports 0.6.0-test6.
The installed Skillchains folder stays untouched.

Sky rings broaden with height into a bell profile; normal continuation expiry
keeps its existing fade but now descends/contracts to the floor glyph AFTER
the deadline. The floor glyph returns to its old low placement, independent
of floor-ring height. The opener gets its filled white expansion back.

During MB opportunity, the larger outlined glyph breathes in/out without
spinning. On a confirmed burst, the small disc flashes opaque white with an
opaque elemental trace; the larger glyph flickers white/element, rises and
expands while fading, then returns invisibly to rest. The middle ring briefly
flashes white/element and resumes its time-based fade. Source timers and
normal disc rotation are never restarted by these responses.

| Command | Tuning |
| --- | --- |
| `//tsc preview burst Wind` | Local MB preview; try any of the eight elements |
| `//tsc mb idle 0.18` | Large glyph breathing opacity; 0 hides idle breathing |
| `//tsc mb burst 0.8` | Large glyph rising-release opacity |
| `//tsc mb floor 1` | Floor hit-flash strength; 0 disables only this flash |
| `//tsc mb ring 1` | Middle-ring hit-flash strength; 0 disables only this flash |
| `//tsc mb period 2` | Full breath cycle in seconds: one in, one out |
| `//tsc mb rise 0.65` | Rise as a fraction of model height |
| `//tsc mb expand 0.25` | Extra radius during release |
| `//tsc mb opacity 0.3` | Normal middle MB ring opacity, separate from glyphs |
| `//tsc discs height 0.008` | Glyph height above model ground; original low default |
| `//tsc sky expand 0.6` | Bell widening; 0 restores constant-radius sky rings |

Small-disc baseline fill and trace remain `discs opacity` and `discs outline`,
multiplied by global opacity/lifetime. MB idle, release, ring opacity and flash
strengths are independent so you can pare back individual layers. Existing
saved settings survive. `preview demo` remains burst-free; use `preview off`
to restore live rendering. See TESTING.md for verification and late-burst tails.


## 0.5.0 Test5 — two gaps, opening glyph, L2 rotation and full MB window

Install the cumulative TargetSC patch with every FFXI client closed. Preserve
settings; new driver/model/motion/controls and native DLL must be installed
together. Skillchains stays installed as-is (tested against Animation8.6).

Opener combined now has two opposite 12-degree gaps, black surround and muted
hues. The larger white outline glyph expands/fades without spinning, replacing
the plain white expansion. It stays retained but hidden after fading, ready
for future work; there is no permanent stationary glyph under property discs.
The property glyph continues through the MB window. Ground glyphs now share
the floor-ring anchor for terrain clearance.

L2 ground and sky pairs retain their reversed elemental halves while rotating
in time with the property disc. Initial speeds still progress by level and
slow to a stop; each stage can now be tuned separately.

| Command | Effect |
| --- | --- |
| `//tsc mb opacity 1` | MB ring begins opaque; independent of overall opacity |
| `//tsc mb opacity 0.4` | Reduce MB ring opacity; its original gradual fade remains |
| `//tsc discs speed 0.1` | Global speed multiplier (new default) |
| `//tsc discs speed opener 0.5` | Opener initial turns/sec before global multiplier |
| `//tsc discs speed level1 1` | L1 initial turns/sec |
| `//tsc discs speed level2 2` | L2 initial turns/sec, shared with both ring pairs |
| `//tsc discs speed level3 4` | L3 initial turns/sec |
| `//tsc discs speed level4 0` | L4 initially stationary |
| `//tsc ground height 0.39` | Floor rings and glyph anchor (new default) |

MB ring is present during preparation, continuation and MB-only tail; alpha is
its own opacity times remaining MB seconds / 10. Existing saved values survive
installation. New defaults .39/.1 apply to fresh settings and explicit visual
preset resets. Do not reset all visuals just to install this patch.
`//tsc preview opener Fusion`, `//tsc preview chain Fusion 2`, and
`//tsc preview demo` exercise the changes; `//tsc preview off` restores live state.
See TESTING.md for simulated results, retained-effect ownership and live checks.


## 0.4.0 Test4 — optional opener treatments and paired L2 colors

Install the patch over working TargetSC; close every FFXI client before replacing
the DLL. Lua 0.4.0-test4 requires native 0.4.0. Preserve data/settings and your
installed Skillchains. The approved traced glyph is retained on both layers.
Initial opener options are combined: 12-degree gap, black surround, muted hue.

| Command | Comparison |
| --- | --- |
| `//tsc opener preset original` | Full rings, elemental glow, ordinary colors |
| `//tsc opener preset gap` | Only a 12-degree opener gap |
| `//tsc opener preset black` | Only a black opener surround |
| `//tsc opener preset muted` | Only quieter opener colors |
| `//tsc opener preset combined` | Gap, black surround and muted colors |
| `//tsc opener preset quiet` | Gap, no surround and muted colors |
| `//tsc opener gap 12` / `on` / `off` | Exact gap degrees (0–60); on=12, off=0 |
| `//tsc opener glow color` / `black` / `off` | Surround choice; global glow strength still applies |
| `//tsc opener muted on` / `off` | Same hues, reduced saturation/brightness; bare toggles |

Opener presets change only the three opener controls; saved height, motion,
glyph opacity and all other settings survive. Compare on a living target with
`//tsc preview opener Fusion`. Controls update the active drawing immediately.
The gap rotates with opener ground/sky rings and applies to their surrounds;
disc rims and activation/MB/burst effects remain complete circles. Muting also
affects opener disc fills, while glyph lines and activation white stay white.
Black is normal alpha transparency: a dark surround behind the narrow core.

L2 ground and sky pairs each show both elements with reversed halves. Both rings
remain present during white charge, then reveal their two-color palettes.
Try `//tsc preview chain Fusion 2` and the other three L2 properties.
`//tsc preview off` restores live display. Check bridge with `//tsc status`.
See TESTING.md for completed checks and pending FFXI comparisons.


## Skillchains Animation8.2 — paired configuration update

Skillchains' `glow.levels` numeric/string merge warning has been addressed at its config default and save command. Existing settings survive. TargetSC 0.3.0 Test3 Lua, DLL, rings and `lua c` synchronization remain unchanged. If Test3 is already installed, update Skillchains only; check `//sc targetsc` and `//tsc status` after reload. New build needs live verification.

## Paired Skillchains Animation8.1 + TargetSC 0.3.0 Test3 (2026-10-20)

Install **both** addon folders from the matched pairing, not standalone Animation8.1 over Test3. Skillchains reports `2.20.08.25-resonance.7-animation.8.1`, TargetSC reports `0.3.0-test3` with native `0.3.0`. The companion bridge uses Windower `lua c` commands in both directions (subscription, readiness, events, unsubscribe). The prior standalone Animation8.1 publisher contains `lua i` and cannot synchronize with Test3 if copied over the fixed publisher. The renderer tolerates numeric `glow.levels`, but saved XML may still trigger harmless load-time schema warnings. Preserve both `data/` folders and close FFXI before replacing TargetSC's DLL. Verify with `//sc status`, `//tsc sync`, `//sc targetsc`, `//tsc status`; see TESTING.md.

## 0.3.0 Test3 — ground bell, elemental geometry and a working bridge

Read **TESTING.md first**. Author: **A**. Development branch:
`development/targetsc-resonance-test3`, based on Test2 `5d23e29`.
Lua reports `0.3.0-test3`; its matching native DLL reports `0.3.0`.
The Animation8 HUD, images, resolver and SC/MB deadlines are unchanged. Both
bridge directions now use `lua c` to deliver addon commands rather than invoke
functions. **Install both addon folders even if already using Animation8.**

Close every FFXI client before replacing the DLL. Back up both folders, merge
complete `TargetSC/` and `Skillchains/`, and preserve both `data/` directories.
Existing saved values are retained; the following explicit preset restores
Lionstag's latest submitted settings and all new Test3 visual defaults:

```text
//lua load Skillchains
//lua load TargetSC
//tsc preset default
//tsc sync
//tsc status
//sc targetsc
```

Use reload instead of load when appropriate after installation. Expected:
source Skillchains v1, synced=true; publisher subscribed=true, failures=0.
Preview works with a living enemy selected even without the source addon.

### First comparisons

```text
//tsc preview opener Fragmentation,Scission,Impaction
//tsc preview chain Fragmentation 2
//tsc preview demo
```

Run previews separately. `demo` (aliases `umbra` / `full`) runs five simulated
weaponskills with four successful links, no burst events:

| Hit time | Weaponskill | Result |
| --- | --- | --- |
| 0s | Fast Blade | Scission opener |
| 9s | Gust Slash | Detonation, L1 |
| 17s | Nightmare Scythe | Gravitation, L2 |
| 24s | Rudra's Storm | Darkness, L3 |
| 30s | Entropy, Anguta + qualifying Aeonic Aftermath | Umbra, L4 |

Each extension lands exactly one second before the preceding source-style
continuation deadline. This is a cooperative example, not a single-job TP or
weaponswap plan. Umbra is terminal: charge to 33s, rings fade in place, then the
separate MB reminder halo remains until 40s. No spell or MB event is injected.
The actual current Skillchains property resolver validates the combinations.

The other explicit scenarios remain `preview opener`, `pre`, `chain`, `window`,
`expire`, `closed`, `level1`–`level4`, and `off`. Properties with commas need no
spaces. Opener/pre accept up to three properties. `window` and `expire` can
intentionally show an experimental L4 continuation; live L4 remains closed.

### Ring language

| State | Geometry per ground/sky set |
| --- | --- |
| Opener | Main property outside; secondary/tertiary properties concentric inside it; each retains its full color palette |
| Level 1 result | One elemental ring |
| Level 2 result | Two vertically stacked rings, one for each element |
| Level 3 result | Three vertically stacked Light/Darkness-colored rings |
| Level 4 result | Four concentric white/gold or black/purple rings |

An opener appears in place and wobbles; there is no downward fall. At the real
window boundary its sky rings rise, then steadily approach the ground. Both
appearance and opening use the same strike amplitude/damping. Ground rings
settle into a smaller sustained hum; sky rings retain only the damped strike.
Hum frequency slows to zero over the window, while its settled amplitude stays
separate. Each higher result reenergizes the hum. Model size still sets radius
and sky height, but **does not multiply strike/hum displacement**.

Natural expiration freezes the existing ring positions and fades them there,
without an expiration flash. A closed result similarly fades its existing
pair without showing a continuation countdown. The separate central MB halo is
intentionally retained as a reminder for the future MB design. Confirmed bursts
still use the existing independent element shimmer/ripple and do not retime SC/MB.

### Snapshot baseline and tuning

`preset default` / `preset discson` restore sine, period .09, amplitude .3,
damping 3, intensity 1, scale 2, height 1, opacity .3, brightness 4, glow 1,
width 2px, disc opacity .3, and discs enabled. `preset discsoff` restores the
same baseline with persistent discs disabled, leaving the initial white flash.
All visual settings, including height, reset; enabled/debug do not. Presets
save to the current profile. Vivid/gentle/legacy comparisons remain available.

**Amplitude .3 now means .3 world units before intensity, rather than .3 times
estimated model height.** This intentionally removes target-size dependence;
the numeric snapshot value is preserved, not its former size-dependent travel.
All following controls save automatically. Change one while replaying a preview.

| Command | Meaning and range |
| --- | --- |
| `//tsc strike amplitude .3` | Shared strike displacement in world units, 0–1; `flutter` remains an alias |
| `//tsc strike period .09` | Half-cycle seconds, .05–.5; full sine cycle is twice this |
| `//tsc strike damping 3` | Strike decay/sec for both events, 0–8; zero keeps the strike unattenuated |
| `//tsc hum amplitude .018` | Settled ground displacement in world units, 0–.3 |
| `//tsc hum period .12` | Starting half-cycle, .05–1; before level gain |
| `//tsc hum gain .35` | Added amplitude/frequency gain per result level above L1, 0–2 |
| `//tsc hum slowdown 1` | Frequency-decay power, .1–4; larger slows earlier, all reach zero at expiry |
| `//tsc ground height .04` | Floor-ring anchor in world units, 0–1 |
| `//tsc fade duration .8` | Existing-ring fade seconds, .1–1; does not extend a gameplay window |
| `//tsc discs on` / `off` | Persistent property layers; a bare command toggles |
| `//tsc discs opacity .3` | Elemental fill alpha, 0–1, independent of white glyph lines |
| `//tsc discs outline .45` | White glyph-line alpha, 0–1, independent of fill |
| `//tsc discs style glyph` / `outline` / `fill` | Colored glyph, transparent outline-only, or colored fill-only |
| `//tsc discs height .008` | Baseline glyph height in world units, 0–.5; shares ground vibration |
| `//tsc discs speed 1` | Starting-spin multiplier, 0–4; .5 halves it; zero keeps discs still |
| `//tsc discs slowdown 1` | Spin-decay power, .1–4; larger slows earlier; always stops at window close |
| `//tsc awakening on` / `off` | Initial white expansion independent of persistent discs; bare toggles |
| `//tsc awakening opacity .3` | Initial white-flash alpha, 0–1 |

Disc starting rotations are unchanged: opener .5 turns/sec; L1 1; L2 2; L3 4;
L4 stationary. Angles are analytic integrals of the slowing speed, so they do
not jump or reverse near expiry. Property layers reveal alongside the initial
white expansion. The unfilled circle/cross/star/central-square ground glyph
remains; primary property overlaps it, alternatives are smaller and above it.
The later little white/colored pulses have been removed. This is a procedural
interpretation of the inspected icons, not a pixel-identical texture copy.

Existing controls remain: `motion sine|flutter|legacy`, `layout grounded|symmetric|center`,
`opacity 0–1`, `brightness 0–4`, `glow 0–3`, `width 1–8`, `intensity 0–4`,
`scale .25–3`, `height .25–3`. Sine is smooth; flutter deliberately holds discrete
positions. Symmetric converges toward model center; center also limits inward
vibration to the current half-span. Legacy retains the original motion and
does not use the new glyph/hum controls. Lua submissions remain capped at 30Hz.
Use `status`, `help`, `debug on|off`, `sync`, `on|off`, `restart`, and `unload`.

Test3 has passed host simulations, portable geometry tests and a 32-bit Windows
cross-build. **Its native loading, visual feel and actual gameplay remain FFXI tests.**

---

## Historical Test2 reference (superseded by Test3 above)

## 0.2.0 Test2 — ground-first charge, flutter and visible cores

**Read TESTING.md first.** This batch develops TargetSC only. Paired Skillchains
remains Animation8 (`e3a8b63`, `resonance.7-animation.8`), including its source
state, bridge, HUD code and all assets. Author: **A.** New branch:
`development/targetsc-resonance-test2`.

The new native DLL reports **0.2.0**; Lua reports **0.2.0-test2**. Close **all
FFXI clients** before replacing `TargetSC/libs/_TargetSC.dll`, then merge the
complete `TargetSC/` folder and preserve `data/`. The full testing ZIP also
contains the complete, unchanged Animation8 Skillchains runtime. If already
running Animation8, updating only TargetSC is sufficient.

### First comparison

```text
//lua load Skillchains
//lua load TargetSC
//tsc preset vivid
//tsc preview opener Liquefaction,Impaction
//tsc preview chain Fragmentation 2
```

Use reload instead of load for already loaded addons after installing. The
**vivid preset** deliberately pushes this test to scale 2, opacity 1, intensity
2, 2px cores, brightness 1, glow .8 and disc opacity .32. Saved settings are
otherwise preserved. `preset gentle` gives a quieter starting point; neither
preset resets height or debug. `preset legacy` selects original motion and
turns discs off. This is for comparison, not a claim that the new native stroke
is identical to the old world-width raster.

### Phase-specific local previews

Select a living enemy. These scenarios do not send game actions or source
bridge events. `//sc anim preview ...` remains a separate HUD-only preview.

| Command | Scenario |
| --- | --- |
| `//tsc preview opener [property[,property...]]` | Ground charge 0–3s; sky enters/countdown 3–10s; no MB |
| `//tsc preview pre [property]` | Ground-only charge, stopping at 3s before countdown |
| `//tsc preview chain [property] [1-4]` | Successful white recharge 0–3s; countdown 3–9s; MB to 10s (L4 is closed) |
| `//tsc preview window [property] [level]` | Countdown begins immediately, no staged hit or pre-window |
| `//tsc preview expire [property] [level]` | Last second of continuation, then independent MB tail |
| `//tsc preview closed [property] [level]` | Closed result, charge settles into MB-only state; no SC opportunity |
| `//tsc preview demo [property] [level]` | Opener at 0, source-like opening at 3, chain at 5, new opening at 8, burst at 9, SC ends 14, MB ends 15 |
| `//tsc preview level1` through `level4` | Successful chain examples (Liquefaction/Fusion/Light/Radiance) |
| `//tsc preview off` | Return to live state |

`//tsc preview Fragmentation 2` still works and now aliases the **single chain**
scenario; chat explicitly reports its phases. No-argument preview is opener.
Only opener/pre/demo allow up to three comma-separated opening properties.
The full demo's L4 result is closed, so it has no post-chain SC countdown.
Window/expire are deliberately open-window experiments even for a chosen L4
palette. Live closed-chain semantics remain authoritative.

### Motion and readability controls

| Command | Meaning / range |
| --- | --- |
| `//tsc motion flutter` | Held alternate positions; no tween between flutter samples (default) |
| `//tsc motion sine` | Smooth oscillation on the new phase timeline |
| `//tsc motion legacy` | Original immediate paired opening and decaying 13Hz wobble |
| `//tsc layout grounded` | Lower ring near feet; sky approaches it; opposed flutter (default) |
| `//tsc layout symmetric` | Pair converges toward model center |
| `//tsc layout center` | Flutter toward the center and back toward the current separated positions |
| `//tsc flutter period 0.15` | Seconds held per alternate position, .05–.5; a full back/forth takes twice this |
| `//tsc flutter amplitude 0.28` | Fraction of model height before intensity/damping, 0–1 |
| `//tsc flutter damping 0.85` | Exponential amplitude decay per second after opening, 0–8 |
| `//tsc intensity 2` | Vibration and transient response multiplier, 0–4 |
| `//tsc width 2` | Screen-pixel minimum core thickness, 1–8, independent of model scale/distance |
| `//tsc brightness 1` | Core alpha multiplier, 0–4; opacity eventually saturates at 1 |
| `//tsc opacity 1` | Overall alpha, 0–1 |
| `//tsc glow 0.8` | Surrounding luminous width/alpha, 0–3; 0 removes halo bands |
| `//tsc discs on` / `off` | Procedural circle/star glyph layer |
| `//tsc discs opacity 0.32` | Ground disc fill alpha, 0–1 |
| `//tsc scale 2` / `height 1` | Existing model sizing controls, .25–3 |
| `//tsc status` / `debug on` | Phase/settings, source health and native diagnostics |

The native stroke projects the 3D centerline first and widens it with bounded
screen-space joins. It preserves projected depth/rhw, uses the scene depth
test, writes no depth and keeps the complete state-block restore. Visible,
unclipped arcs have at least the requested screen thickness; hidden/near-plane
or degenerate arcs are still culled. No wall-through drawing is introduced.

### What to look for

An opener starts with concentric ground strands, a white expansion and fall,
then reveals its property colors and ground glyphs. Source pre-window thirds
map to the white awakening, property reveal/white pulse, and colored pulse.
At the source `sc_open` deadline the sky appears, rises quickly, and converges
through exactly the source continuation lifetime. Countdown does not run in
the pre-window. Opposed flutter is strongest around opening and shrinks with
both exponential damping and remaining separation. L3 uses a slower flutter
and 11-rad/s light modulation; L4 uses faster flutter and 23/28-rad/s gold or
purple perimeter flicker, including its white charge.

Successful chains briefly consolidate strands/discs, recharge the paired
resonance white and restore sky separation. Their core color transition spans
0.30s centered on `sc_open`, matching Animation8's white recharge. New openers
replace all earlier geometry and pending burst visuals on that enemy.

The discs are **procedural circle/four-point-star glyphs**, inspired by the
property icons; they do not load or reproduce the icons' exact artwork. They
spin every 2s for openers, 1s for L1 chains, .5s for L2, .25s for L3, and remain
still white/black for L4. Secondary/tertiary discs are larger/lower. Disc alpha
follows the source continuation fraction; a closed L4 can retain its still
MB-only disc until the independent source MB deadline. Turn discs off to
compare ring movement alone. Custom elemental assets and model databases
remain future work.

MB shimmer/ripple origin is retained from Test1 in this batch. Confirmed
bursts remain independent and cannot reset SC/MB deadlines; paired-ring MB
ripples will be revisited after motion/readability testing.

Static Lua/native geometry tests and x86 compilation are distinct from live
FFXI tests. The original rings have user-confirmed live rendering at scale 2;
**this new 0.2.0 animation/native revision has not been tested in FFXI**.

---


## Historical Test1 reference (retained)

Windower 4 companion to the personal Skillchains fork. Author: **A.**
Version **0.1.0 / testing batch 1**. New work is on `targetsc-companion-v0.1`
in the Skillchains repository; neither master nor the personal resonance branch
is changed. This branch keeps TargetSC in its own directory so a later merge
or extraction into a separate repository remains straightforward.

TargetSC draws extremely thin, translucent ground/sky rings around the selected
living enemy. An opening property strikes at the creature's center; two rings
separate, briefly vibrate, and converge using Skillchains' continuation deadline.
A confirmed chain collapses the old pair in 0.12s and reopens the new elemental
strands. Confirmed spell bursts add a short shimmer and outward ripple without
changing either deadline. A subdued central halo carries the independent MB tail.

**Start with TESTING.md.** The supplied DLL has been cross-compiled and inspected
as PE32/i386. Lua and simulated event/lifecycle tests passed. **It has not been
loaded in Windower or tested in FFXI.** No screenshot or render is presented as a
live result.

## Skillchains Animation8 paired package — 2026-10-19

The sibling Skillchains addon now uses a true dark-center
capsule perimeter and three seamless rim-halo textures.
A faster 2D L4 electrical cadence, slower L3 shimmer, and
user-controllable pre-window glow may guide later native 3D
ring revisions. The TargetSC 0.1.0 DLL, Lua, 3D effects,
authoritative deadlines and bridge are **unchanged** in this
paired test archive; see TESTING.md for the new 2D FFXI checklist.

## Skillchains Animation7 paired package — 2026-10-19

Skillchains adds white-refill/color-fade timing and new 64px mirrored
rounded ghost-glow border caps. Its HUD no longer instantiates
vertical/center flare sprites; glow is configurable by skillchain
level. The paired TargetSC 0.1.0 addon remains unchanged:
native binary, Lua, 3D rings, bridge, MB and deadline behavior.
See the cumulative TESTING.md files before in-game testing.

## Skillchains Animation6 paired package

The new Animation6 package contains Skillchains-only rounded end
flaring and renderer optimizations, with TargetSC 0.1.0 unchanged.
All TargetSC native/DLL files, world rings, SC/MB clocks and bridge
protocol remain compatible. See both `TESTING.md` files. Close
FFXI only if replacing TargetSC's loaded DLL.

## Skillchains Animation3 paired test — 2026-10-19

This paired package contains Skillchains' updated rounded opener,
first-beat caption entrance, dark-track/halo refinements, smaller
well-spaced learning icons, and the independent `//sc icons offset`
command. The complete TargetSC companion is included **unchanged**:
its DLL, world-space rings, event bridge and Magic Burst handling
are exactly the same as the preceding paired build. This is a
compatibility build, not an in-game-verified TargetSC update.
See both copies of `TESTING.md` for installation and testing steps.

## Paired Skillchains Animation2 test (2026-10-19)

The latest testing branch `development/skillchains-resonance-animation3`
only updates Skillchains HUD appearance, including smaller
properly scaled property icons, simultaneous stroke/text
fading, single white opener expansion, gradual skillchain
color changes and EnemyBar2-derived soft-alpha flares.
TargetSC 0.1.0's DLL, Lua, rings and bridge protocol
are unchanged. The two-folder test package is named
`Skillchains-TargetSC-Animation2-test`; future
ring/disc redesign belongs in TargetSC's separate
development conversation. Existing native and gameplay
tests remain pending. If TargetSC is already installed,
only Skillchains Lua/assets require replacement and
`//lua reload Skillchains` is sufficient. Otherwise
close FFXI before replacing a DLL.

## Related Skillchains HUD animation test — 2026-10-18

The paired `Skillchains-TargetSC-Animation1-test` package
contains a newer Skillchains HUD with stronger source-clocked
resonance effects and compact learning icons. **TargetSC's own code
and DLL are unchanged in this batch.** The companion still receives
the same Skillchains event/deadline snapshots. Its requested ground/
sky rings and property discs will be developed independently after
the Skillchains in-game check. No level-4 or native live validation is
claimed. The existing `//tsc sync` command requests an authoritative
source state snapshot, useful after load/reload ordering or missed
events, without inventing another animation event.

## Current development: Skillchains Grid1 (2026-10-18)

The branch `development/targetsc-resonance-grid` carries a layout-only
Skillchains Ctrl+drag update. The existing TargetSC 0.1.0 DLL and bridge
remain unmodified. A paired full test package with both addon folders is
produced by `.github/workflows/targetsc-grid-testing.yml`.
The shared struck-bell and composite MB-underbar design is recorded in
[`docs/SHARED_RESONANCE_PLAN.md`](docs/SHARED_RESONANCE_PLAN.md).
Those animations have **not** been implemented here.

## Historical 0.1.0 installation/reference

1. Close the FFXI clients before replacing native DLL files. Back up existing
   `Windower/addons/Skillchains/` and its `data/` folder.
2. Merge the testing ZIP's **two folders**, `TargetSC/` and `Skillchains/`, into
   `Windower/addons/`, preserving all existing `data/`. Do not create an extra
   nested addon folder. Do not install the repository ZIP as an addon.
3. The complete Skillchains update includes **five Lua files**:
   `Skillchains.lua`, `skills.lua`, `resonance_ui.lua`, `learning_ui.lua`, and
   `targetsc_bridge.lua`, plus all 14 property icons. No DLL goes in Skillchains.
4. Confirm `TargetSC/libs/_TargetSC.dll` is present, then load:

   ```text
   //lua load Skillchains
   //lua load TargetSC
   //tsc status
   ```

   If Skillchains was already loaded, use `//lua reload Skillchains` before
   loading TargetSC. `//sc status` reports `resonance.6-targetsc.1`.
5. Select a living enemy, then `//tsc preview Liquefaction 1`. No weapon skill,
   spell, input injection or server action is generated by preview.

TargetSC does not auto-load Skillchains. If the source is absent, live effects
wait quietly after one explanatory notice; controlled preview still works.
Use `//tsc sync` after correcting load order or `//tsc status` to diagnose.
The native module and Skillchains are independent: unloading TargetSC leaves
Skillchains' existing UI active. Unloading Skillchains clears live TargetSC
state; reloading it announces availability and requests a fresh snapshot.

## Historical 0.1.0 commands

| Command | Effect |
| --- | --- |
| `//tsc on` / `//tsc off` | Enable or disable drawing and subscription |
| `//tsc status` | Version, source/session health, SC/MB time left, target, native hook/device counters |
| `//tsc preview [property] [level]` | Timed local preview on the selected living enemy |
| `//tsc preview off` | Return to live state |
| `//tsc opacity 0.65` | Translucency, range 0–1 |
| `//tsc scale 1` | Overall model-relative scale, range 0.25–3 |
| `//tsc height 1` | Vertical estimate multiplier, range 0.25–3 |
| `//tsc intensity 0.65` | Vibration, strike and burst intensity, range 0–2 |
| `//tsc debug on` / `off` | Event/lifecycle log; off by default |
| `//tsc sync` | Recover from an interrupted/missing event stream |
| `//tsc restart` / `unload` | Graceful local lifecycle commands |
| `//tsc help` or `//tsc` | Full chat-only help |
| `//sc targetsc` | Publisher subscription, sequence and send-failure status |

`//targetsc` is also accepted. Numeric settings persist through Windower `config`
under the addon's `data/`; no user's settings are shipped in the package.

Preview defaults to Liquefaction and infers its normal tier. Property names are
case-insensitive; elemental aliases such as `fire`, `ice`, `wind` are accepted.
Try `Fusion 2`, `Distortion 2`, `Light 3`, `Darkness 3`, `Radiance 4`, `Umbra 4`.
An optional explicit level selects the visual tier for experimentation.
Each preview strikes immediately, chains at 3s, bursts at 6s, ends continuation
at 10s and ends MB at 13s. Rerun the command to repeat it. Switching target,
losing the entity, death, zoning or entering a cutscene cancels preview. A real
new state for that enemy also returns control to live combat.

## Palette and separate windows

- Level 1: individual elemental strands; a multi-property opener may expose
  several colors without claiming a successful higher-level chain.
- Level 2: closely stacked strands at both heights: Fusion light/fire,
  Fragmentation lightning/wind, Gravitation dark/earth, Distortion water/ice.
- Level 3: three subtle concentric rings, white/off-white/gold for Light or
  black/black-purple/black-blue for Darkness.
- Level 4: four concentric white-gold or black-purple rings. An aeonic tier
  already resolved by Skillchains is preserved even if the action animation's
  property name is Light/Darkness.

Separation holds during Skillchains' opening delay, then shrinks over its exact
continuation interval. A brief white-tinted exit flash surrounds expiry. The
visual flash can last up to 0.22s beyond that deadline; it does not extend the
window. A closed chain has no continuing SC opportunity: its opening flourish
settles into the central MB halo after 0.65s. MB expiry is independent; a burst
never reopens a continuation window.

## Integration and rendering

Skillchains alone observes combat and defines properties/timers. The optional
bridge sends short process-local `lua i` messages on state transitions,
snapshots and lifecycle changes. There is **no cross-client IPC**, filesystem
polling, per-frame console traffic, or combat interpretation in TargetSC.
The receiver detects sequence gaps, keeps absolute `os.clock()` deadlines and
records latency/clock differences rather than introducing competing timers.
See [docs/BRIDGE.md](docs/BRIDGE.md) for the versioned interface.

Lua generates a bounded frame of thin ring geometry at 30 Hz; native functions
submit that complete frame under a lock. The native scene callback reads the
model's display position each scene frame, using the same reference strategy
as TargetRing, then projects rings using the game's view/projection matrices
and real depth. Depth writes are off. A complete D3D8 state block restores
render states, textures, shaders and stream 0. No textures or shader compilation
are needed. At most 24 ring bands, 64 segments each and one draw submission
are used for the current enemy; inactive frames draw nothing. A 250ms native
watchdog hides a frozen Lua snapshot. Normal unload drains/unregisters the
callback; DLL detach also unregisters without waiting under the loader lock.

The SceneHook ABI 2 header is byte-identical to both reference addons. Loading,
unloading and owner handoff alongside TargetRing/TargetLines still require
live validation. Older private draw_scene hooks may fail to initialize; status
reports the hook failure instead of installing a competing patch.

Radius uses TargetRing's model-size/scale approach. Height is a **model-size
estimate**, not a measured animated mesh or exact head bone. Very tall, wide,
floating or custom DAT models may need `height`/`scale` tuning. Lua validates
ID/index, health and target eligibility at 30 Hz; native reads that index every
scene frame. A missing entity-array signature suppresses drawing and increments
tracking failures; it never draws at a guessed world origin.

## Diagnostics and evidence

Run `//tsc debug on`, reproduce a short sequence, then `//tsc status` and
`//sc targetsc`. Return `TargetSC/data/TargetSC-debug.log` and the status text.
The transition-only log rotates at approximately 1 MiB to `.log.1`.

- `source=waiting/absent`: compatible Skillchains not loaded or subscription
  reply missing. Load it and `//tsc sync`.
- `events` stays unchanged during actual WS: inspect `//sc targetsc`, bridge
  file installation, and Skillchains console errors. It normally stays unchanged
  between state transitions; there is no heartbeat per frame.
- `gaps`/`rejected`: missing or malformed frames. Resync is requested after gaps;
  `//tsc sync` also recovers manually.
- `clock delta` over 0.20s: processing latency or a clock discrepancy; inspect
  the log. TargetSC retains the source deadlines and does not silently retime.
- Native `device=pending`, zero `frames`, hook/signature errors: initialization
  or SceneHook compatibility issue. Include the complete status text.
- Rising `tracking_failures`: entity array or model-position lookup failure.
- Rising `state_failures`: D3D state capture/configuration/restore issue.
- `unknown burst elements`: a confirmed ability/WS burst lacked a reliable
  resource element. This build deliberately skips its color instead of guessing;
  confirmed spell bursts with known resource elements are supported.

## Source and build

All native source, the unchanged SceneHook header and licenses are included.
See [docs/BUILD.md](docs/BUILD.md). Use a **32-bit** toolchain; a 64-bit DLL cannot
load into FFXI. Build information and source commit are in `BUILD_INFO.json` in
curated packages. The tests and build commands are reproducible without FFXI;
none substitutes for actual game testing.

## Credits

Broguypal's TargetRing supplies the BSD-licensed SceneHook, device discovery,
projection and display-position reference code. MogSafe's MIT-licensed
TargetLines informs native state submission, ring/halo layering, motion and
lifecycle design. See `THIRD_PARTY_NOTICES.md` and `licenses/` for exact source
commits and full notices. Existing Skillchains credits and license are retained
inside its own folder.

## Changelog

### 2026-10-22 — TargetSC 0.11.1 Test11.1 (A)

Restore the large glyph's ordinary white breath at level two; retain MB ring color cycling and confirmed-burst elemental tint/bloom. No settings or other animation changes.

### 2026-10-22 — TargetSC 0.11.0 Test11 (A)

Adopt the complete effective Killala 16:41:47 profile as visual defaults; layer immediate full MB bloom/lift and shared trace return over continuous breathing; add signed -4..4 post-hold SC descent with exact old motion at 0. Preserve saved settings, steady MB ring, source clocks and native/HUD runtime.

### 2026-10-22 — TargetSC 0.10.1 Test10.1 (A)

Keep the MB ring vertically steady through idle hum, property transitions and burst responses, using nominal anchors at every level. Preserve property-disc wobble/lift and all other animation/settings. Host simulation; live acceptance pending.

### 2026-10-22 — 0.10.0 Test10 (A)

Low clapper MB ring/glyph, shared nonzero breathing, L2 color cycling, independent reverse spin, immediate master-capped elemental strike/lift, damped shimmer and shared quintic return; configurable restraint and classic comparison; unchanged four-link timeline with valid local MBs. Preserve latest Skillchains Animation8.8 and native 0.5.0.

### 2026-10-19 — 0.3.0 Test3 (A)

- Fix bidirectional command delivery; test real addon handlers in both load orders.
- Same world-space strike for appearance/opening, independent sustained slowing
  ground hum, no opener fall, source-timed in-place natural/terminal fades.
- Full opener palettes and requested concentric/stacked L1–L4 hierarchy.
- Joined native color sectors; circle/full-cross/star/central-square outlines,
  separate fill/line alpha, smaller/higher secondary layers, spin-to-stop.
- Independent awakening switch, snapshot-default/discs comparison presets,
  coherent tuning handlers and complete no-burst four-link Umbra demo.
- Animation8 HUD/assets/combat preserved; complete paired package and x86 source.
- Local automated verification only; Test3 FFXI/live performance pending.


### 2026-10-19 — 0.2.0 Test2 (A.)

- Ground-first source-relative charge, delayed sky entry, explicit phase previews,
  configurable held-position flutter/sine/legacy and three pair layouts.
- Projected minimum-pixel cores, independent brightness/glow controls, vivid
  comparison preset and bounded procedural property discs.
- Animation8 HUD and bridge remain byte-identical; MB redesign deferred.
- Automated Lua/native geometry checks and Windows cross-build; live pending.


### 2026-10-18 — 0.1.0 / testing batch 1 (A.)

- First standalone Lua-loaded SceneHook renderer with delicate paired rings,
  bell vibration, deadline-driven convergence and collapse/reopening.
- Optional Skillchains v1 state bridge, independent MB tail, confirmed spell
  burst shimmer/ripple, L1–L4 palettes, preview, settings and diagnostics.
- Windows i386 cross-compilation and simulated/static checks completed;
  Windower loading, visual quality and multibox performance remain live tests.

### 2026-10-21 — 0.4.0 Test4 (A)

Optional exact opener gap, black/colored/no surround, muted hue-preserving colors, selective comparison presets; complete reversed L2 palettes on ground/sky. Retain user-approved traced glyph from d981e9d7. Native/Lua API 0.4.0; current Skillchains/bridge unchanged.

### 2026-10-21 — 0.5.0 Test5 (A)

Two opposite opener gaps; retained expanding opening glyph replaces filled flash and permanent base; shared L2 disc/ring rotation; independent stage speeds and full-window MB opacity; property glyph follows MB life; resettable .39 height/.1 speed. Current Animation8.6 HUD/bridge preserved.

### 2026-10-21 — 0.6.0 Test6 (A)

Bell-profile sky rings and post-deadline down/in close; independent original low glyph anchor; filled opener expansion; MB breathing and coordinated confirmed-hit floor/ring/rising-glyph response; independent strengths and eight-element local preview. Native 0.5.0 and Animation8.6 unchanged.


2026-10-21 Test7: configurable height-driven bell taper, separate SC/MB display, deadline pulses and MB response controls; Killala defaults; plain opener fill and stationary SC fade. Author: A.


2026-10-21 Test8: sustained MB property glyph, minimum spin, separate MB starting/master opacity, synchronized selectable endings and optional bell hold; preserved saved tuning. Author: A.


2026-10-21 Test9: lifted black/white-gold terminal stars, larger terminal discs, synchronized source-driven MB white introductions; preserved Animation8.7 and native 0.5.0. Author: A.


2026-11-16 unified Test3 (0.13.0): large MB glyph rises white to the MB ring and lands with the trace; dimmer intro glyph; native 0.6.0 gradient two-element discs; killala preset; every-frame SC opening sweep; SC positions presets. Test2 promoted to master as known-good. Author: A.

2026-11-16 unified Test3.1 (0.13.1): HUD countdown no longer freezes after smooth animation periods; gradient SC rings (openers split). Author: A.

2026-11-16 unified Test3.2 (0.13.2): rings turn in step with the property disc easing to its minimum, lit-side shading, glow spin multiplier, MB ring settles onto the large glyph during endings. Author: A.

2026-11-16 unified Test3.3 (0.13.3): firm blend option for rings and discs. Author: A.

2026-11-16 unified Test3.4 (0.13.4): MB burst glows get lit side, added spin, flicker and width controls. Author: A.

2026-11-17 unified Test3.5 (0.13.5): native 0.7.0 radial disc fill; awakening fade and size. Author: A.

2026-11-17 unified Test3.6 (0.13.6): opener-only property-disc fill fade and size. Author: A.

2026-11-17 unified Test3.7 (0.13.7): awakening fade until default|open|close|1-9. Author: A.

2026-11-17 unified Test3.8 (0.13.8): native 0.8.0 opener arc fade with length, curve, lead/trail and glow follow. Author: A.

2026-11-17 unified Test3.9 (0.13.9): previews may draw on yourself. Author: A.

2026-11-17 unified Test4.0 (0.14.0): native 0.9.0; opener sections with stacked two-color arcs. Author: A.

2026-11-17 unified Test4.1 (0.14.1): opener spin slowdown and minimum. Author: A.

2026-11-17 unified Test4.2 (0.14.2): opener discs outline. Author: A.

2026-11-17 unified Test4.3 (0.14.3): optional frames classic|even|full. Author: A.

2026-11-17 unified Test4.4 (0.14.4): link disc fade/size/lines; Light/Darkness elements disc look. Author: A.

2026-11-17 unified Test4.5 (0.14.5): level 3 Light/Darkness rings and four-color MB ring cycle. Author: A.

2026-11-17 unified Test4.6 (0.14.6): level 3 Light white strands with element-colored inner glows; white MB ring. Author: A.

2026-11-17 unified Test4.7 (0.14.7): Light glows wait for the window; Light MB ring matches the lowest ring. Author: A.

2026-11-17 unified Test4.8 (0.14.8): large glyph fades at its risen height; hidden at rest. Author: A.

2026-11-17 unified Test4.9 (0.14.9): MB burst bloom with three opacity points and glyph-line copies; preview mb light/dark; native 0.10.0. Author: A.

2026-11-17 unified Test5.0 (0.15.0): target handoff fades (detarget, switch out/in), preview off fade, preview switch. Author: A.

2026-11-17 unified Test5.1 (0.15.1): Radiance MB ring like a level-3 Light middle ring; level-4 disc inner/middle/outer/position/size/height. Author: A.

2026-11-17 unified Test5.2 (0.15.2): Radiance/Umbra ring looks and close sequences, shimmer, level-4 opacity overrides. Author: A.

2026-11-17 unified Test5.3 (0.15.3): preview umbra = Darkness closed by Umbra. Author: A.

2026-11-18 unified Test5.4 (0.15.4): level-4 open time, Umbra bloom/MB ring/disc size, Radiance glyph. Author: A.

2026-11-18 unified Test5.5 (0.15.5): Radiance three-disc stack. Author: A.

2026-11-18 unified Test5.6 (0.15.6): Umbra spin, same-size sky rings, two blooms, floor glyph, glyph copies. Author: A.

2026-11-18 unified Test5.7 (0.16.0, native 0.11.0): Umbra gyro/swallow endings, Umbra lines/disc/core controls. Author: A.

2026-11-18 unified Test5.8 (0.16.1): Umbra ending when open, white glyph, stays gone, MB ring at the disc. Author: A.

2026-11-18 unified Test5.9 (0.16.2): longer Umbra swallow ranges, MB deadline cap. Author: A.

2026-11-18 unified Test6.0 (0.17.0): Umbra collapse ending and glyph lift. Author: A.

2026-11-18 unified Test6.1 (0.18.0, native 0.12.0): kill animations (MB and SC), kill detection in the embedded engine. Author: A.

2026-11-18 unified Test6.2 (0.18.1): kill tuning (calmer SC halves, flickering seam, MB rings freeze and flicker out in the element color, faster larger second bloom). Author: A.

2026-11-18 unified Test6.3 (0.18.2): MB kill freezes; rings and discs flicker out together in the element color; MB bloom drawn in; glyphs grow with the kill bloom. Author: A.
