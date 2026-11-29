# [High Version Optimised] CHF6 Lite v1.0 (Chocapic13's Shaders Edit)

> An optimised, reworked build of **Chocapic13' Shaders V6 Lite**.

---

## About

Keeps the original V6 Lite look, rewrites how the rendering pipeline is organised,
and turns previously hard-coded constants into adjustable options.
Made for players who want "the original Lite feel + usability on modern versions +
a handful of tweakable options".

## Features

| Feature | Details |
|---|---|
| Look | Original Chocapic13 V6 Lite colour grading and lighting preserved |
| Code structure | gbuffer implementation consolidated into `lib/`; each program is a thin wrapper, easier to maintain |
| Volumetric light | Quality / length / strength are adjustable; shafts are **occluded by clouds** |
| Lens flare | Occlusion changed to a 9-tap average, so the flare **fades and shrinks smoothly** as the sun is covered instead of flickering |
| Sun glow | Has its own strength option and reacts to occlusion |
| Underwater | Underwater fog density and underwater ambient are adjustable |
| Light colour | Block light and held light can each be tuned on **three RGB channels** |
| Presets | One-click switching between Low / Medium / High / Cinematic |
| Localisation | Full Simplified Chinese + English, with a tooltip for every option |
| Dimensions | Separate simplified pipelines for the Nether (`world-1`) and the End (`world1`) |

## Requirements

| Item | Requirement |
|---|---|
| Shader loader | **Iris** (recommended) or OptiFine |
| Tested | Minecraft **26.3** + Iris **1.11.7** + Sodium |
| Untested | Older versions, OptiFine (all versions) |

## Install

1. Install Iris (Fabric or NeoForge)
2. Drop the zip into `.minecraft/shaderpacks/`
3. In game: **Options → Video Settings → Shader Packs**, then select this pack

## Settings screen

| Page | Contents |
|---|---|
| About | Author, origin and licence information (hover to read) |
| Visuals | Base ambient, underwater ambient, underwater fog density, sun glow, volumetric light (quality / length / strength), glint strength, lens flare (toggle / strength), vignette (toggle / strength) |
| Lights | Block light (brightness + red / green / blue), held light (brightness + red / green / blue) |
| Shadows | Shadow resolution, shadow distance (in chunks, 4–16) |
| Post | Exposure, contrast, saturation, vibrance, sharpen (toggle / strength) |
| Terrain | Vegetation sway |
| Compatibility | Underwater FOV fix (only needed on old versions) |

## Presets

| Preset | Sway | Volumetric light | Shadows | Other |
|---|---|---|---|---|
| Low | Off | Low quality | 512 / 4 chunks | Lens flare off |
| Medium | On | Medium quality | 1024 / 8 chunks | Original look |
| High | On | High quality | 2048 / 16 chunks | — |
| Cinematic | On | High quality, long shafts | 4096 / 16 chunks | Strong flare, strong vignette, exposure 1.5 |

## Performance tips

- Short on VRAM? Lower **shadow resolution** first, then **shadow distance**
- "Volumetric light quality = High" costs roughly 7× the medium setting
- Turning **lens flare** off saves about 50 transcendental operations per pixel
- Turning **sharpen** off saves 4 neighbour taps

## Known issues

- Reloading shaders rapidly over and over can knock the GPU driver out
  (not caused by this pack — it is the reload rate)
- Only fully verified on 26.3

---

## License

This pack is a modified version of Chocapic13' Shaders and follows the author's
rules **verbatim**. The full text is reproduced below and is also shipped as
`LICENSE.txt` inside the pack.

!! DO NOT REMOVE !! !! DO NOT REMOVE !!

This code is from Chocapic13' shaders
Read the terms of modification and sharing before changing something below please !
!! DO NOT REMOVE !! !! DO NOT REMOVE !!


Sharing and modification rules

Sharing a modified version of my shaders:
-You are not allowed to claim any of the code included varying "Chocapic13' shaders" as your own
-You can share a modified version of my shaders if you respect the following title scheme : " -Name of the shaderpack- (Chocapic13' Shaders edit) "
-You cannot use any monetizing links
-The rules of modification and sharing have to be same as the one here (copy paste all these rules varying your post), you cannot make your own rules
-I have to be clearly credited
-You cannot use any version older than "Chocapic13' Shaders V4" as a base, however you can modify older versions for personal use
-Common sense : if you want a feature from another shaderpack or want to use a piece of code found on the web, make sure the code is open source. varying doubt ask the creator.
-Common sense #2 : share your modification only if you think it adds something really useful to the shaderpack(not only 2-3 constants changed)


Special level of permission; with written permission from Chocapic13, if you think your shaderpack is an huge modification from the original (code wise, the look/performance is not taken varying account):
-Allows to use monetizing links
-Allows to create your own sharing rules
-Shaderpack name can be chosen
-Listed on Chocapic13' shaders official thread
-Chocapic13 still have to be clearly credited


Using this shaderpack varying a video or a picture:
-You are allowed to use this shaderpack for screenshots and videos if you give the shaderpack name varying the description/message
-You are allowed to use this shaderpack varying monetized videos if you respect the rule above.


Minecraft website:
-The download link must redirect to the link given varying the shaderpack's official thread
-You are not allowed to add any monetizing link to the shaderpack download

If you are not sure about what you are allowed to do or not, PM Chocapic13 on http://www.minecraftforum.net/
Not respecting these rules can and will result varying a request of thread/download shutdown to the host/administrator, with or without warning. Intellectual property stealing is punished by law.

---

## Credits

| Item | Notes |
|---|---|
| **Chocapic13** | Original Chocapic13' Shaders V6 Lite, the base of this pack |
| **MakeUp Ultra Fast** (LGPL-3.0) | Block ID classification ideas (used for the vegetation sway groups) were inspired by its `block.properties` |
| Iris / Sodium | Loader and rendering optimisation |
