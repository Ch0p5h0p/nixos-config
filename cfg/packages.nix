{ pkgs, inputs, ... }:

let
  # TODO: Check + fix/remove commented packages

  # Languages and toolchains
  languages = with pkgs; [
    gcc
    clang
    rustup
    jdk11
    jdk21
    jdk25
    python3
    opam
    windows.mingw_w64
  ];

  # Development tools
  development = with pkgs; [
    git
    gnumake
    cmake
    nasm
    evcxr
    nixd
    nixfmt
    rustfmt
    rust-analyzer
    clang-tools
    gdb
    gradle
    github-cli
    prettier
    valgrind
    strace
    ltrace
    lazygit
    spirv-cross
    sqlite
    gef
  ];

  # Editors
  editors = with pkgs; [
    neovim
    emacs
    vim
    zed-editor-fhs
  ];

  # Creative applications
  creative = with pkgs; [
    aseprite
    audacity
    gimp
    inkscape
    kicad
    krita
    libreoffice
    musescore
    tiled
  ];

  # Desktop and shell
  desktop = with pkgs; [
    kitty
    fish
    starship
    niri
    fuzzel
    xwayland-satellite
    wl-clipboard
    brightnessctl
    qt6Packages.qt6ct
    kdePackages.qtstyleplugin-kvantum
    kdePackages.dolphin
    loupe
    quickshell
    kdePackages.polkit-kde-agent-1
    adwaita-icon-theme
    catppuccin-gtk
    gtk-layer-shell
    kdePackages.layer-shell-qt
    xdg-desktop-portal-gnome
  ];

  # Audio
  audio = with pkgs; [
    pipewire
    wireplumber
    pavucontrol
    qpwgraph
    easyeffects
    calf
    cava
    lsp-plugins
    supercollider
    surge-xt
    vmpk
    flite
    gst_all_1.gst-libav
    gst_all_1.gst-plugins-bad
  ];

  # Gaming
  gaming = with pkgs; [
    steam
    prismlauncher
    gamescope
    protonup-qt
    olympus
    dusklight
    deadlock-mod-manager
    r2modman
    pince
  ];

  # Emulation
  emulation = with pkgs; [
    dolphin-emu
    mgba
    azahar
  ];

  # Internet and communication
  internet = with pkgs; [
    firefox
    discord
    vesktop
    spotify
    tailscale
    proton-vpn
    _1password-gui
  ];

  # Networking
  networking = with pkgs; [
    networkmanager
    bluez
    bluez-tools
    dnsmasq
    nmap
    arp-scan
    dsniff
    wireshark
    termshark
    ethtool
    iw
    wpa_supplicant
    wget
    speedtest-cli
  ];

  # System utilities
  system = with pkgs; [
    docker
    flatpak
    qemu
    virt-manager
    gparted
    dosfstools
    efibootmgr
    grub2
    os-prober
    zram-generator
    kbd
    man-db
    man-pages
    sudo
  ];

  # General utilities
  utilities = with pkgs; [
    bat
    bottom
    btop
    fastfetch
    fd
    fzf
    jq
    lsd
    zoxide
    zellij
    tmux
    ranger
    tree
    tldr
    zip
    unzip
    file
    less
    lynx
    w3m
    mpv
    vlc
    pstree
    reptyr
    smem
    strace
  ];

  # Fonts
  fonts = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    nerd-fonts.space-mono
    nerd-fonts.symbols-only
  ];

  # External flake packages
  external = [
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  packages = {
    inherit
      languages
      development
      editors
      creative
      desktop
      audio
      gaming
      emulation
      internet
      networking
      system
      utilities
      external
      ;
  };

in
{
  environment.systemPackages = builtins.concatLists (builtins.attrValues packages);

  fonts.packages = fonts;
}
