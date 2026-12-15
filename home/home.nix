{ pkgs, ... }:

{
  imports = [
    ./packages.nix
    ./programs/fish.nix
    ./programs/kitty.nix
    ./programs/niri.nix
    ./programs/noctalia.nix
    ./programs/starship.nix
    ./programs/zellij.nix
  ];

  home.username = "radar77";
  home.homeDirectory = "/home/radar77";

  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
}
