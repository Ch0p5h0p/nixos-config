# NixOS Configuration

My personal NixOS configuration stuff

## Overview
- Hostname: `mars`
- Arch: x86_64-linux
- NixOS target: 26.11
- Desktop: Niri + Noctalia
- Shell: Fish
- Terminal: Kitty

## Structure
```
.
├── config/     # App configs
├── flake.lock
├── flake.nix
├── home        # User-level config
├── README.md
└── system      # General system config
```

## Maintenance
### Updating flake inputs
```
nix flake update
```

### Evaluate the config
```
nix eval .#nixosConfigurations.mars.config.system.build.toplevel.drvPath
```

### Rebuild
```
sudo nixos-rebuild switch --flake .#mars
```

## Notes
- Neovim config maintained separately [here](https://github.com/Ch0p5h0p/nvim-config)
