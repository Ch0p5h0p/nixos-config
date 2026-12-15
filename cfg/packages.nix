{ pkgs, inputs, ... }:

let
  inherit (pkgs) lib;

  # Return a package if it exists in nixpkgs.
  # Missing attributes are skipped for now.
  get = name: lib.attrByPath (lib.splitString "." name) null pkgs;

  resolve = names: builtins.filter (pkg: pkg != null) (map get names);

  # Languages and toolchains
  languages = resolve [
    "gcc"
    "clang"
    "rustup"
    "jdk11"
    "jdk21"
    "jdk25"
    "python3"
    "opam"
    "mingw_w64"
    "openjdk"
  ];

  # Development tools
  development = resolve [
    "git"
    "gnumake"
    "cmake"
    "nasm"
    "evcxr"
    "nixd"
    "nixfmt"
    "rustfmt"
    "rust-analyzer"
    "clang-tools"
    "gdb"
    "gef"
    "gradle"
    "github-cli"
    "prettier"
    "valgrind"
    "strace"
    "ltrace"
    "lazygit"
    "vineflower"
    "spirv-cross"
    "sqlite"
  ];

  # Editors
  editors = resolve [
    "neovim"
    "emacs"
    "zed-editor-fhs"
    "vim"
  ];

  # Creative applications
  creative = resolve [
    "aseprite"
    "audacity"
    "gimp"
    "inkscape"
    "kicad"
    "krita"
    "libreoffice"
    "musescore"
    "tiled"
    "vectorcraft"
  ];

  # Desktop and shell
  desktop = resolve [
    "kitty"
    "fish"
    "starship"
    "niri"
    "fuzzel"
    "xwayland-satellite"
    "wl-clipboard"
    "brightnessctl"
    "qt6ct"
    "kvantum"
    "dolphin"
    "loupe"
    "fuzzel"
    "otter-launcher"
    "quickshell"
    "wayland"
    "xdg-desktop-portal-gnome"
    "polkit-kde-agent"
    "adwaita-icon-theme"
    "catppuccin-gtk"
  ];

  # Audio
  audio = resolve [
    "pipewire"
    "wireplumber"
    "pavucontrol"
    "qpwgraph"
    "easyeffects"
    "calf"
    "cava"
    "lsp-plugins"
    "supercollider"
    "surge-XT"
    "rakarrack-plus"
    "vmpk"
    "flite"
    "gst_all_1.gst-plugins-bad"
    "gst_all_1.gst-libav"
  ];

  # Games and emulation
  gaming = resolve [
    "steam"
    "prismlauncher"
    "gamescope"
    "protonup-qt"
    "dolphin-emu"
    "mgba"
    "azahar"
    "pico-8"
    "olympus"
    "dusklight"
    "deadlock-modmanager"
    "r2modman"
    "pince"
  ];

  # Internet and communication
  internet = resolve [
    "firefox"
    "discord"
    "vesktop"
    "spotify"
    "tailscale"
    "protonvpn-gui"
    "onepassword-gui"
  ];

  # Networking and system utilities
  system = resolve [
    "networkmanager"
    "bluez"
    "bluez-tools"
    "dnsmasq"
    "docker"
    "flatpak"
    "qemu"
    "virt-manager"
    "gparted"
    "dosfstools"
    "efibootmgr"
    "grub2"
    "os-prober"
    "nmap"
    "arp-scan"
    "dsniff"
    "wireshark"
    "termshark"
    "ethtool"
    "iw"
    "wpa_supplicant"
    "ufw"
    "zram-generator"
    "amd-ucode"
    "arch-audit"
  ];

  # General utilities
  utilities = resolve [
    "bat"
    "bottom"
    "btop"
    "fastfetch"
    "fd"
    "fzf"
    "jq"
    "lsd"
    "zoxide"
    "zellij"
    "tmux"
    "ranger"
    "tree"
    "tldr"
    "zip"
    "unzip"
    "wget"
    "file"
    "less"
    "man-db"
    "man-pages"
    "lynx"
    "w3m"
    "mpv"
    "vlc"
    "fastfetch"
    "pstree"
    "reptyr"
    "smem"
    "speedtest-cli"
    "reflector"
    "kbd"
  ];

  # Fonts
  fonts = resolve [
    "noto-fonts"
    "noto-fonts-cjk-sans"
    "noto-fonts-emoji"
    "nerd-fonts.space-mono"
    "nerd-fonts.symbols-only"
    "nerd-fonts.rubik"
  ];

  # External flake packages
  external = [
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  # Package groups
  packages = {
    inherit
      languages
      development
      editors
      creative
      desktop
      audio
      gaming
      internet
      system
      utilities
      external
      ;
  };

in
{
  environment.systemPackages = lib.flatten (builtins.attrValues packages);

  fonts.packages = fonts;
}
