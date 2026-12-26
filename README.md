# dotfile

A modular, gaming-focused NixOS configuration with a Bash TUI installer.

> **Status:** early development. Do not use this repository as an installation
> image or deploy it to a daily-use machine yet.

## Goals

- NixOS Unstable, Flakes and Home Manager.
- Hyprland + Noctalia desktop with a Nord visual theme.
- Gaming-first software selection.
- Hardware-aware profiles for AMD, NVIDIA, Intel and virtual machines.
- Btrfs + Snapper and Limine boot support.
- A Bash TUI installer that prepares a real machine and generates
  host-specific NixOS configuration.
- Optional, independently switchable modules.

## Repository layout

- `flake.nix` — inputs and dynamically discovered host configurations.
- `modules/nixos/` — system-level NixOS modules.
- `modules/home/` — Home Manager modules.
- `profiles/drivers/` — hardware driver profiles.
- `hosts/<hostname>/` — generated per-machine configuration and hardware data.
- `install/` — Bash TUI installer (planned).

The installer will create `hosts/<hostname>/configuration.nix` and
`hardware-configuration.nix`. The flake exposes a host only after its
configuration file exists.

## Development principles

- Never hard-code disk devices, UUIDs, passwords or Secure Boot keys.
- Never enable passwordless sudo or set a default user password.
- Detect hardware, but let the user review the selected driver profile.
- Keep installation destructive actions behind explicit confirmation.
- Keep the installer separate from NixOS module evaluation.
- Validate changes with `nix flake check` and host-specific evaluation.

## Current stage

The repository is being refactored away from its original VM-only prototype.
The first milestone is the reusable NixOS/Home Manager module foundation.
