{ pkgs, ... }:

{
  imports = [
    ./packages.nix
    ./programs/bottom.nix
    ./programs/fastfetch.nix
    ./programs/fish.nix
    ./programs/kitty.nix
    ./programs/niri.nix
    ./programs/noctalia.nix
    ./programs/starship.nix
    ./programs/zed.nix
    ./programs/zellij.nix
  ];

  home.username = "radar77";
  home.homeDirectory = "/home/radar77";

  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
}
