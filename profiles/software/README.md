# Software profiles

Software groups will be implemented as composable NixOS and Home Manager
modules. Planned groups:

- `base`: essential CLI tools used by the CI inventory.
- `desktop`: Hyprland, Noctalia and desktop applications.
- `gaming`: game launchers, compatibility layers and overlays.
- `creative`: media, graphics and office applications.
- `development`: compilers, debuggers, language tools and IDEs.
- `full`: enables all user-approved groups.

Each group must remain independently switchable. A profile is a preset, not a
separate copy of package declarations.
