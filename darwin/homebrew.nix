{ primaryUser, ... }:
{
  # nix-homebrew installs and pins Homebrew itself, migrating the existing install
  nix-homebrew = {
    enable = true;
    autoMigrate = true;
    user = primaryUser;
  };

  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = false;
      upgrade = false;
      cleanup = "zap";
    };

    casks = [
      "maccy"
      "protonvpn"
      "raycast"
      "shottr"
      "iina"
      "librewolf"
      "spotifast"
      "zapfast"
      "utm"
      "serein"
      "zed"
    ];

    brews = [
      "mole"
      "opencode"
      #"rustup"
      #"ghidra"
    ];

    taps = map (name: { inherit name; trusted = true; }) [
      "crmne/tap"
      "ViceVerse-cz/homebrew-serein"
    ];
  };
}
