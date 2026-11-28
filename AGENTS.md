# Bump 'n' Jump

Native 6809 CoCo 3 / GMC conversion of Data East's arcade Bump 'n' Jump. Read
README.md and wiki/index.html before changing build, extraction, audio, or
platform code.

- Reuse LadyBug and Pengo patterns recorded in wiki/lessons.html.
- Keep arcade reference fidelity separate from CoCo screen adaptation.
- Build through bash scripts/build.sh in Ubuntu WSL. Windows entry:
  ./bump-n-jump.ps1.
- Keep each tester payload within $C000-$DFFF, mutable state below $0800,
  and framebuffer at $0800-$7FFF.
- Preserve explicit cartridge visibility, SCS, PIA sound routing, cold mute,
  and PSG write timing. Prove live ROM bytes before runtime diagnosis.
- Keep generated outputs and commercial program/system ROM bytes in ignored
  locations.
- Do not rename selector cues as game events without trigger evidence.
- Report emulator checks and physical hardware listening separately.
- Update the HTML wiki when recording platform constraints or lessons.