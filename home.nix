{ config, pkgs, ... }:

{
  home = {
    username = "jon";
    homeDirectory = "/home/jon";
    stateVersion = "26.11";
  };

  home.file = {
    ".config/alacritty".source = ./alacritty;
    ".config/dunst".source = ./dunst;
    ".config/fastfetch".source = ./fastfetch;
    ".config/hypr".source = ./hypr;
    ".config/waybar".source = ./waybar;
  };

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    hyprcursor.enable = true;
    x11.enable = true;
    name = "Adwaita";
    package = pkgs.adwaita-icon-theme;
    size = 24;
  };

  home.packages = [
    pkgs.alacritty
    pkgs.dconf
    pkgs.gnome-2048
    pkgs.gnome-calculator
    pkgs.gnome-calendar
    pkgs.gnome-mahjongg
    pkgs.gnome-mines
    pkgs.gnome-sudoku
    pkgs.hyprpicker
    pkgs.hyprscreenshot
    pkgs.mousepad
    pkgs.pavucontrol
    pkgs.ristretto
    pkgs.showtime
  ];

  dconf = {
    settings = {
      "org/gnome/desktop/interface" = {
        color-scheme = "prefer-dark";
      };
    };
  };

  gtk = {
    enable = true;
    iconTheme = {
      name = "Qogir-Dark";
      package = pkgs.qogir-icon-theme;
    };
    theme = {
      name = "Qogir-Dark";
      package = pkgs.qogir-theme;
    };
  };

  programs.bash = {
    enable = true;
    initExtra = ''
      echo
      fastfetch
      echo
      export PS1='\[\e[1;36m\][\u@\h:\w]$ \[\e[0m\]'
    '';
    shellAliases = {
      "neofetch" = "fastfetch";
    };
  };

  programs.btop = {
    enable = true;
    settings = {
      color_theme = "tokyo-night";
    };
  };

  programs.rofi = {
    enable = true;
    theme = "~/.local/share/rofi/themes/Tokyo-Night.rasi";
  };

  programs.vim = {
    enable = true;
    settings = {
      expandtab = true;
      number = true;
      relativenumber = true;
      shiftwidth = 4;
      tabstop = 4;
    };
    extraConfig = ''
      filetype plugin indent on
      set softtabstop=4
      set smartindent
      syntax on
    '';
  };

  services.udiskie = {
    enable = true;
    automount = false;
  };

  xdg = {
    enable = true;
    userDirs = {
      enable = true;
      createDirectories = true;
      desktop = "${config.home.homeDirectory}/Área de Trabalho";
      documents = "${config.home.homeDirectory}/Documentos";
      download = "${config.home.homeDirectory}/Downloads";
      music = "${config.home.homeDirectory}/Músicas";
      pictures = "${config.home.homeDirectory}/Imagens";
      projects = "${config.home.homeDirectory}/Projetos";
      publicShare = "${config.home.homeDirectory}/Público";
      templates = "${config.home.homeDirectory}/Modelos";
      videos = "${config.home.homeDirectory}/Vídeos";
    };
  };
}
