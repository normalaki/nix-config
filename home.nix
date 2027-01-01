{ config, pkgs, ... }:

{

  imports = [
    ./modules/dots/file-placement-home.nix
  ];
  home.username = "user";
  home.homeDirectory = "/home/user";

  # Packages that should be installed to the user profile.  # mpv
  programs.mpv = {
    enable = true;
    config.volume = 75;
  };
  home.packages = with pkgs; [
    htop
    fortune
    vesktop
    tenacity
    qt6Packages.qt6ct
    qt6Packages.qtstyleplugin-kvantum
    audacious
    yt-dlp
    fastfetch
    krita
    qbittorrent
    luanti
    tty-clock
    genact
    pipes
    cava
  ];

  # Fastfetch
  xdg.configFile."fastfetch/config.jsonc".source =
    "${pkgs.fastfetch}/share/fastfetch/presets/examples/13.jsonc";

  # allacritty
  programs.alacritty = {
    enable = true;
    theme = "catppuccin_mocha";
    settings = {
      font = {
        size = 9;
        normal = {
          family = "JetBrainsMono Nerd Font";
          style = "Regular";
        };
        bold = {
          family = "JetBrainsMono Nerd Font";
          style = "Bold";
        };
        italic = {
          family = "JetBrainsMono Nerd Font";
          style = "Italic";
        };
      };
    };
  };

# Cursor
  home.pointerCursor = {
    enable = true;
    name = "Bibata-Modern-Classic";
    package = pkgs.bibata-cursors;
    size=24;
    gtk.enable = true;
    x11.enable = true;
  };

  # Git
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "chkit";
        email = "a@a.com";
      };
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      core.editor = "vim";
    };
  };

  # MIME
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "audio/mpeg" = "audacious.desktop";
      "audio/flac" = "audacious.desktop";
      "audio/ogg" = "audacious.desktop";
      "audio/x-wav" = "audacious.desktop";
      "audio/mp4" = "audacious.desktop";
      "audio/aac" = "audacious.desktop";

      "video/mp4" = "mpv.desktop";
      "video/x-matroska" = "mpv.desktop";
      "video/webm" = "mpv.desktop";
      "video/avi" = "mpv.desktop";
      "video/quicktime" = "mpv.desktop";
    };
  };

  gtk = {
    enable = true;
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    theme = {
      package = pkgs.flat-remix-gtk;
      name = "Flat-Remix-GTK-Violet-Dark";
    };
  };

  qt = {
    enable = true;
    platformTheme.name = "qt6ct";
    style.name = "kvantum";
  };

  dconf.settings = {
    "org/gnome/desktop/interface".color-scheme = "prefer-dark";
  };

  home.stateVersion = "26.11";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  services.gpg-agent = {
    enable = true;
    defaultCacheTtl = 1800;
    enableSshSupport = true;
  };
}
