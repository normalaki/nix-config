{ pkgs, config, ... }:

{
  imports = [
    ./tlp.nix
    ./nvf.nix
    ./xmonad.nix
  ];
}
