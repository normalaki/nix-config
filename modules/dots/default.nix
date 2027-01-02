{ config, pkgs, ... }:

{

  imports = [
    ./picom/picom.nix
    ./alacritty/alacritty.nix
  ];

  home.file = {
    ".config/xmonad".source = ./xmonad/xmonad;
    ".config/xmobar".source = ./xmonad/xmobar;
    ".config/rofi".source = ./rofi;
  };
}
