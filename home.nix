{ config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the
  # paths it should manage.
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
    prismlauncher
  ];

  # Fastfetch
  xdg.configFile."fastfetch/config.jsonc".source =
    "${pkgs.fastfetch}/share/fastfetch/presets/examples/13.jsonc";

  # Xfconf
  xfconf.settings = {
    xsettings = {
      "Gtk/FontName" = "Fira Sans 10";
      "Gtk/MonospaceFontName" = "JetBrains Mono 10";
    };
    xfwm4 = {
      "general/title_font" = "Fira Sans Bold 10";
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

  # Themes
  gtk = {
    enable = true;
    theme = {
      name = "Nordic-darker";
      package = pkgs.nordic;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };

  qt = {
    enable = true;
    platformTheme.name = "qtct";
    style.name = "kvantum";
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
