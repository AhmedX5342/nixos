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
- Neovim
- Polybar
- Rofi
- Picom
- GTK themes and icons
- Shell utilities
- Scripts and wallpapers
