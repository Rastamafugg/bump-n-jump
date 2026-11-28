# Bump 'n' Jump for the CoCo 3

This repository is the initial scaffold for a native 6809 conversion of Data East USA's 1982 arcade game Bump 'n' Jump to a CoCo 3 with 512 KiB of RAM and a GMC cartridge using the SN76489 sound generator. The repository layout follows the reusable LadyBug and Pengo project structure:

- src/: 6809 source, including the standalone GMC cue tester.
- scripts/: build entry point and reusable extraction/compression utilities.
- assets/arcade/: retained arcade reference data.
- assets/coco/: adapted CoCo assets.
- tiled/: arcade and CoCo screen maps.
- docs/: project notes and planning.
- build/: ignored generated outputs.
- wiki/: HTML project notes and the copied 6809 reference pages.

## Arcade reference

The installed MAME 0.220 metadata identifies driver bnj as a clone of brubber in btime.cpp, titled “Bump 'n' Jump” (1982, Data East USA). The main CPU is a DECO C10707 at 750 kHz, with program ROMs ad08.12b at $A000, ad07.12c at $C000, and ad06.12d at $E000 (24 KiB total). The audio CPU is a MOS Technology M6502 at 500 kHz with ad05.6c at $E000 (4 KiB).

MAME describes a 256×240 raster rotated 270 degrees, yielding a portrait 240×256 presentation, at 57.444853 Hz. Graphics ROMs are ad00.4e, ad01.4f, and ad02.4h in gfx1 (24 KiB), and ad03.10e and ad04.10f in gfx2 (8 KiB). Audio uses two AY-3-8910A PSGs at 1.5 MHz plus discrete sound in mono.

The installed archive is ~/mame/roms/bnj.zip. MAME 0.220 verifies the set as best available: pb-4.2d.bin is a known no-dump ROM. No commercial arcade or CoCo system ROM bytes are stored in this repository.

## Toolchain and current commands

The intended build environment is Ubuntu under WSL with python3, Pillow, lwasm, xroar, and mame available on PATH. requirements.txt records the Pillow dependency.

~~~powershell
./bump-n-jump.ps1 check-env
~~~

~~~sh
bash scripts/build.sh check-env
~~~

The environment check reports tool paths and versions, imports Pillow, checks for ~/mame/roms/bnj.zip, and runs mame -verifyroms bnj. The remaining build actions currently report that their phase is not implemented.

## Planned phases

1. Extract and document arcade graphics, screen state, and audio references.
2. Phase 0: record arcade truth, the hardware memory map, and implementation roadmap.
3. Adapt the arcade presentation to the CoCo 3 display modes.
4. Build GMC SN76489 cue testers and report emulator checks separately from physical hardware listening.
5. Implement and verify the game engine.

See the project wiki at wiki/index.html for the current hardware summary and reusable platform lessons.