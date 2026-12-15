{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # System administration
    dosfstools
    efibootmgr
    os-prober

    # System documentation
    man-db
    man-pages

    # Recovery / emergency editing
    vim
  ];
}
