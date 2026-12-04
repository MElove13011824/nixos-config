# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This is a NixOS flake configuration for a Hyprland-based desktop environment with Gruvbox theming. The setup includes configurations for desktop, laptop, and VM hosts with modular organization.

## Build and Development Commands

### System Management
- `sudo nixos-rebuild switch --flake .#<host>` - Build and switch to configuration (replace `<host>` with desktop/laptop/vm)
- `nh os switch` - Alternative rebuild using nh helper (aliased as `nix-switch`)
- `nh os test` - Test configuration without switching (aliased as `nix-test`)  
- `nh os switch --update` - Update flake inputs and rebuild (aliased as `nix-update`)
- `nh clean all --keep 5` - Clean old generations, keep 5 (aliased as `nix-clean`)

### Code Formatting
- `treefmt` - Format all Nix and shell files using nixfmt and shfmt
- Uses treefmt.toml configuration with nixfmt for .nix files and shfmt for .sh files

### Installation
- `./install.sh` - Interactive installation script that sets username, host, and builds system

## Architecture

### Flake Structure
- **flake.nix**: Main flake definition with inputs (nixpkgs, home-manager, hyprland, etc.) and host configurations
- **flake.lock**: Locked input versions
- **inputs**: Key dependencies include nixpkgs-unstable, home-manager, hyprland, and various Hyprland ecosystem packages

### Host Configurations
Located in `hosts/` directory:
- **desktop/**: Desktop configuration with performance CPU governor
- **laptop/**: Laptop-specific configuration  
- **vm/**: Virtual machine configuration
- Each host imports `hardware-configuration.nix` and `modules/core`

### Module Organization
**Core Modules** (`modules/core/`): System-level NixOS configuration
- Modular imports including bootloader, hardware, networking, security, services
- Key modules: system.nix, user.nix, wayland.nix, pipewire.nix, steam.nix

**Home Modules** (`modules/home/`): User-level home-manager configuration  
- Application configurations organized by function
- Major components:
  - `hyprland/`: Window manager configuration with config.nix, variables.nix
  - `waybar/`: Status bar configuration
  - `zsh/`: Shell configuration with aliases and keybinds
  - `vscode/`: Visual Studio Code configuration with extensions
  - `scripts/`: Custom shell scripts in scripts/ subdirectory

### Key Variables
- Username: Set in flake.nix (currently "karlo")
- System: x86_64-linux
- Host selection: desktop/laptop/vm passed as specialArgs

### Scripts and Utilities
Located in `modules/home/scripts/scripts/`:
- System utilities: toggle-blur.sh, toggle-opacity.sh, compress.sh, extract.sh
- Hyprland helpers: wallpaper-picker.sh, screenshot.sh, power-menu.sh
- Scripts are exported as packages in `modules/home/scripts/default.nix`

### Package Management
- Custom packages in `pkgs/` directory (e.g., 2048 game)
- Flake inputs include specialized package sets (nix-gaming, zen-browser, ghostty)
- NUR (Nix User Repository) integration

### Theming
- Gruvbox Dark Hard color scheme throughout
- Consistent theming across GTK, terminal, and Hyprland
- Wallpapers stored in `wallpapers/` with gruvbox and nixos collections

## Development Notes

- Configuration follows modular design with clear separation between system and user configs
- Install script handles username replacement and host selection
- Hardware configuration automatically copied from /etc/nixos/ during installation
- Uses unstable nixpkgs channel for latest packages
- Excludes documentation and media files from formatting via treefmt.toml