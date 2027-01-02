{ pkgs, config, ... }:

{
  services.picom = {
    enable = true;
    backend = "glx";
    settings = {
      blur = {
        method = "dual_kawase";
        strength = 5;
        background = true;
      };
    };
    extraConfig = ''
      animations = (
        {
          triggers = [ "open", "show" ];
          preset = "appear";
          duration = 0.12;
        },
        {
          triggers = [ "close", "hide" ];
          preset = "disappear";
          duration = 0.12;
        }
      );
    '';
  };
}
