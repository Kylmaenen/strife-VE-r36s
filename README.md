# Strife: Veteran Edition for R36S / PortMaster

Builder and PortMaster launcher for **The Original Strife: Veteran Edition** on
R36S-class devices running dArkOS/dArkOSRE/ArkOS with PortMaster.

This repository does **not** contain the commercial game data. You need a
legitimate GOG/Steam copy and must copy the data files yourself.

## Build

Open the **Build Strife VE R36S port** GitHub Action and run it manually. The
artifact contains a ready-to-copy PortMaster layout:

```text
StrifeVE.sh
strifeve/
  strife-ve.aarch64
  strife.cfg
  chocolate-strife.cfg
  strife-ve.gptk
  README-ASSETS.txt
```

Copy `StrifeVE.sh` to `/roms2/ports/` and copy the `strifeve` folder to
`/roms2/ports/strifeve/`.

## Required Game Data

From your GOG install of `The Original Strife - Veteran Edition`, copy these
items into `/roms2/ports/strifeve/`:

```text
strife1.wad
SVE.wad
voices.wad
strife-music.cfg
music/
movies/        optional; the launcher currently skips intro movies by default
```

The launcher forces the software renderer and a conservative SDL setup for
R36S. OpenGL is intentionally disabled because it is the path most likely to
fail or glitch on this hardware.

## Source

The engine source is cloned at build time from the public GPL release:

https://github.com/svkaiser/strife-ve

Game data remains proprietary and is not redistributed here.
