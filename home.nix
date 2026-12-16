{ config, pkgs, ... }:

{
	home.username = "ahmed";
	home.homeDirectory = "/home/ahmed";
	home.stateVersion = "26.05";
	programs.bash = {
	  enable = true;

	  shellAliases = {
	    btw = "echo I use nixos, btw";

	    ll = "ls -alF";
	    la = "ls -A";
	    l = "ls -CF";
	    fd = "fdfind";

	    ahmed-testmanager = "node '/home/ahmed/programming/projects/MCQ Assessments manager/server.js'";
	    ahmed-habittracker = "cd '/home/ahmed/programming/projects/habit tracker' && npm run dev";
	    ahmed-fixcap = "xmodmap | grep -i 'mod3\\|mod4\\|hyper'";
	    flatten = "~/bash-scripts/flatten-copy.sh";
	    folder-map = "~/bash-scripts/folder-map.sh";
	  };

	  bashrcExtra = ''
	    # Prompt: [user@hostname:directory]$
	    PS1='[\u@\h:\w]\$ '

	    # History
	    HISTCONTROL=ignoreboth
	    HISTSIZE=10000
	    HISTFILESIZE=20000
	    shopt -s histappend checkwinsize

	    # NVM
	    export NVM_DIR="$HOME/.nvm"
	    [ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
	    [ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"

	    # Flutter
	    export PATH="$PATH:$HOME/flutter-sdk/flutter_linux_3.24.3-stable/flutter/bin"

	    # Rust
	    [ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

	    # Android Studio
	    export CAPACITOR_ANDROID_STUDIO_PATH=/snap/bin/android-studio

	    # Zoxide
	    eval "$(zoxide init bash --cmd cd)"

	    # Atuin
	    eval "$(atuin init bash)"

	    # Supercode
	    export PATH="$HOME/.supercode/bin:$PATH"

	    # OpenCode
	    export PATH="$HOME/.opencode/bin:$PATH"

	    # pnpm
	    export PNPM_HOME="$HOME/.local/share/pnpm"
	    export PATH="$PNPM_HOME:$PATH"
	  '';
	};
	home.packages = with pkgs; [
		  # Browsers
		  brave

		  # Office
		  libreoffice

		  # File manager and utilities
		  baobab
		  thunar
		  copyq
		  yazi
		  gedit

		  # Desktop environment
		  (polybar.override {
		    pulseSupport = true;
		    i3Support = true;
		  })
		  rofi
		  picom
		  feh
		  brightnessctl
		  playerctl
		  networkmanagerapplet
		  dex
		  betterlockscreen

		  # Terminal
		  kitty
		  alacritty

		  # Shell utilities
		  fastfetch

		  # Themes
		  papirus-icon-theme
		  adwaita-icon-theme
		  gnome-themes-extra
		  gsettings-desktop-schemas
		  catppuccin-gtk

		  # Development
		  vscode
		  neovim

		  # Other utilities
		  xset
		  xmodmap
		  xrandr
		  yad
		  procps
		  jq
		  bc
		  pulseaudio
	];
	
	programs.git = {
	  enable = true;

	  userName = "Ahmed Ayman";
	  userEmail = "ahmed.aaaeg@gmail.com";
	};
	
	
	gtk = {
	  enable = true;
	  colorScheme = "dark";

	  theme = {
	    name = "Catppuccin-Mocha-Standard-Blue-Dark";
	    package = pkgs.catppuccin-gtk;
	  };

	  iconTheme = {
	    name = "Papirus-Dark";
	    package = pkgs.papirus-icon-theme;
	  };

	  cursorTheme = {
	    name = "Adwaita";
	    package = pkgs.adwaita-icon-theme;
	  };

	  gtk3.extraConfig = {
	    gtk-application-prefer-dark-theme = true;
	  };

	  gtk4.extraConfig = {
	    gtk-application-prefer-dark-theme = true;
	  };
	};

	dconf.enable = true;

	dconf.settings = {
	  "org/gnome/desktop/interface" = {
	    gtk-theme = "Catppuccin-Mocha-Standard-Blue-Dark";
	    icon-theme = "Papirus-Dark";
	    cursor-theme = "Adwaita";
	    color-scheme = "prefer-dark";
	  };
	};
	
	xdg.configFile = {
	  "i3/config".source = ./dotfiles/i3/config;

	  "polybar/config.ini".source = ./dotfiles/polybar/config.ini;

	  "polybar/launch.sh".source = ./dotfiles/polybar/launch.sh;

	  "polybar/scripts".source = ./dotfiles/polybar/scripts;

	  "picom/picom.conf".source = ./dotfiles/picom/picom.conf;
	  
	  # Application configurations
	  "kitty/kitty.conf".source = ./dotfiles/kitty/kitty.conf;
	  "alacritty/alacritty.toml".source = ./dotfiles/alacritty/alacritty.toml;

	  # Neovim configuration directory
	  "nvim" = {
	    source = ./dotfiles/nvim;
	    recursive = true;
	  };

	  # Atuin configuration
	  "atuin/config.toml".source = ./dotfiles/atuin/config.toml;
	};
	
	xdg.configFile."rofi" = {
	    source = ./dotfiles/rofi;
	    recursive = true;
	};
	
	home.file.".local/bin/mic-toggle.sh" = {
	  source = ./dotfiles/scripts/mic-toggle.sh;
	  executable = true;
	};
	
	# Laptop display script (for a second monitor)
	#home.file.".local/bin/display-i3.sh" = {
	# source = ./scripts/display-i3.sh;
	#executable = true;
	#};

	services.xsettingsd = {
	  enable = true;

	  settings = {
	    "Net/ThemeName" = "Catppuccin-Mocha-Standard-Blue-Dark";
	    "Net/IconThemeName" = "Papirus-Dark";
	    "Gtk/CursorThemeName" = "Adwaita";
	    "Gtk/FontName" = "Ubuntu 10";
	  };
	};
	
	# flameshot
	services.flameshot = {
	  enable = true;

	  settings = {
	    General = {
	      useX11LegacyScreenshot = true;
	      captureActiveMonitor = true;
	      showStartupLaunchMessage = false;
	    };
	  };
	};
	
	# bash tools
	programs.atuin = {
	  enable = true;
	  enableBashIntegration = true;
	};

	programs.zoxide = {
	  enable = true;
	  enableBashIntegration = true;
	};
}
