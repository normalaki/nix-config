{ config, pkgs, ... }:

{
  home.file = {
    ".config/xmonad".source = ./xmonad/xmonad;
    ".config/xmobar".source = ./xmonad/xmobar;
    ".config/rofi".source = ./rofi;
  };
}
