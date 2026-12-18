# NixOS Configuration

My personal NixOS configuration built with **Nix Flakes** and **Home Manager**.

## Features

- Nix Flakes and Home Manager
- NixOS 26.05
- X11 and i3 Window Manager
- Ly Display Manager
- Kitty and Alacritty terminals
- Neovim and VS Code
- Brave and Firefox
- LibreOffice
- Thunar and Yazi file managers
- Catppuccin Mocha GTK theme
- Papirus icons
- Rofi application launcher and network manager
- Polybar status bar
- Picom compositor
- Feh wallpaper management
- CopyQ clipboard manager
- Betterlockscreen
- Flameshot screenshots
- PipeWire audio
- Atuin shell history
- Zoxide directory navigation
- Git configuration

## Repository Structure

```text
.
├── flake.nix
├── flake.lock
├── configuration.nix
├── home.nix
├── hardware-configuration.nix
└── dotfiles
    ├── i3
    ├── nvim
    ├── polybar
    ├── rofi
    ├── picom
    ├── scripts
    └── wallpapers
```

## Configuration

- **configuration.nix** – System settings, bootloader, networking, display server, window manager, audio and system services.
- **home.nix** – User packages, shell configuration, GTK themes, Git, and Home Manager settings.
- **flake.nix** – Nixpkgs and Home Manager inputs, system configuration and deployment.
- **hardware-configuration.nix** – Hardware-specific configuration.
- **dotfiles/** – Desktop, application and script configurations.

## Installation

Clone the repository:

```bash
git clone https://github.com/AhmedX5342/nixos.git /etc/nixos
cd /etc/nixos
```

Rebuild the system:

```bash
sudo nixos-rebuild switch --flake /etc/nixos#nixos-ahmed
```

## Dotfiles

Desktop and user configurations are managed through Home Manager.

Configurations include:

- i3 window manager
- Polybar
- Neovim
- Rofi
- Picom
- GTK themes and icons
- Shell utilities
- Scripts and wallpapers

## Scripts
scripts in /dotfiles/scripts are copied into ~/.local/bin

## Virtual Machine Configuration

this repo belongs to the main nixos setup.
the config for the nixos vm machine lives in nixosVM (github.com/AhmedX5342/nixosVM)

## Monitors Configurations
use these scripts switch between monitor configs:
1. Default Monitor Config:
In this config, if a second monitor is connected, it will be used and the primary monitor (laptop's monitor) will turn off. Otherwise, the primary monitor will stay on.
```bash
monitor-default
```
note: the monitor-default script is run everytime i3 reloads (mod + shift + r)

2. VM Monitor Config:
In this config, the secondary monitor is used as the primary monitor, but workspace 6 is moved to the laptop's screen. Workspace 6 will contain the virtual machine. Also, virtual machine manager is automatically launched in workspace 6 and is ready to start the nixosVM.
```bash
monitor-vm
```

3. Hybrid Monitor Config:
In this config, the first 5 workspaces are moved to the secondary monitor, while the remaining 3 are moved to the primary monitor (the laptop's monitor).
```bash
monitor-hybrid
```
