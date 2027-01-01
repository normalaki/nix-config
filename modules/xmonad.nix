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
    thunar
    dunst
    lxqt.lxqt-policykit
    brightnessctl
  ];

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
