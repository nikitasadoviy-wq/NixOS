# Installer libraries

Planned Bash helper modules:

- `ui.sh`: TUI rendering and input.
- `hardware.sh`: hardware discovery and confirmation.
- `disk.sh`: disk listing and destructive-operation safeguards.
- `filesystem.sh`: Btrfs layout and mount configuration.
- `bootloader.sh`: Limine setup and optional Secure Boot workflow.
- `drivers.sh`: explicit driver profile selection.
- `configuration.sh`: host configuration generation.
- `deploy.sh`: final NixOS installation and first-boot handoff.

Keep helpers sourceable and testable. No disk-writing behavior belongs in
hardware detection or UI modules.
