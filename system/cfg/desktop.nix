{ pkgs, ... }:

{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  programs.niri.enable = true;
  programs.xwayland.enable = true;

  programs.nix-ld.enable = true;

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  services.displayManager.noctalia-greeter = {
    enable = true;

    greeter-args = "";

    settings = {
      cursor = {
        theme = "Bibata-Modern-Ice";
        size = 24;
        path = "${pkgs.bibata-cursors}/share/icons";
      };

      keyboard = {
        layout = "us";
      };
    };
  };

  programs.gpu-screen-recorder = {
    enable = true;
    ui.enable = true;
  };

  security.polkit.enable = true;

  xdg.mime = {
    enable = true;
    defaultApplications = {
      "application/zip" = "org.kde.ark.desktop";
      "inode/directory" = "org.kde.dolphin.desktop";
    };
  };

  fonts.packages = with pkgs; [
    nerd-fonts.space-mono
  ];
}
