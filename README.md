# nix-config

## Install

1. Enable Full Disk Access for your terminal (System Settings → Privacy & Security → Full Disk Access).
2. `xcode-select --install`
3. `git clone https://github.com/dev-westie/macos-nix-config.git ~/.config/nix`
4. `cd ~/.config/nix && ./bootstrap`

Full Disk Access is per terminal app; grant it to each terminal you run `nixcfg switch` from.

## Stack

- **nix-darwin**
- **home-manager**
- **nix-homebrew**
- **nixpkgs-unstable**

## Tree

    .
    ├── README.md
    ├── bootstrap              
    ├── flake.nix
    ├── flake.lock
    ├── Justfile
    ├── darwin/
    │   ├── default.nix        Module wiring
    │   ├── settings.nix       macOS defaults
    │   └── homebrew.nix       Homebrew
    └── home/
        ├── default.nix
        ├── packages.nix       Nix packages
        ├── shell.nix          Shell related
        └── programs/          Program confugurations
            └── git.nix

## Just commands

| Alias | What it does |
|---|---|
| `just switch` | Apply the config |
| `just build` | Build only, no changes |
| `just update` | Update flake inputs, build, apply |
| `just generations` | List system generations |
| `just changelog` | Show nix-darwin release notes |
| `just fmt` | Format all `.nix` files |
| `just check` | Check the flake |
| `just rollback` | Go back one generation |
| `just brew-upgrade` | Upgrade Homebrew formulae and casks |
| `just clean` | Garbage collect and clean Homebrew |

`nixcfg` is a zsh alias for `just --justfile ~/.config/nix/Justfile`, so `nixcfg switch` works from any directory.

### `just clean`

    sudo nix-collect-garbage --delete-older-than 7d
    nix store optimise
    brew autoremove
    brew cleanup --prune=all

## Deliberate choices

- **Homebrew `cleanup = "zap"`**: activation removes Homebrew formulae and casks not listed in `darwin/homebrew.nix`.
- **Homebrew upgrades are manual**: `onActivation.autoUpdate` and `upgrade` are off; use `just brew-upgrade`.
- **Homebrew is pinned by nix-homebrew**: Homebrew code lives in the Nix store and is migrated/set up by nix-homebrew (`autoMigrate = true`); casks and brews stay in `darwin/homebrew.nix`.
- **Gatekeeper quarantine is off**: `LaunchServices.LSQuarantine = false` weakens Gatekeeper; remove it for default protection.
- **Nix** is managed by the Determinate installer (`nix.enable = false`).
