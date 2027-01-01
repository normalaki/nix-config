{ pkgs, config, ... }:

{
  services.xserver.windowManager.xmonad = {
    enable = true;
    enableContribAndExtras = true;
  };

  environment.systemPackages = with pkgs; [
    xmobar
    dmenu
    rofi
    nemo
    lxqt.lxqt-policykit
    brightnessctl
    libnotify
  ];

  programs.i3lock = {
    enable = true;
    package = pkgs.i3lock-color;
  };

  programs.xss-lock = {
    enable = true;
    lockerCommand = "${pkgs.i3lock-color}/bin/i3lock -n -c 000000";
  };

  services.dunst = {
    enable = true;
    enableX11 = true;
  };

  security.polkit.enable = true;
  systemd.user.services.lxqt-policykit-agent = {
    description = "LXQt PolicyKit Authentication Agent";
    wantedBy = [ "graphical-session.target" ];
    wants = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.lxqt.lxqt-policykit}/bin/lxqt-policykit-agent";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
    };
  };


}
