{ primaryUser, ... }:
{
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
      "keka"
      "firefox"
      "spotifast"
      "zapfast"
      "utm"
      "serein"
      "zed"
      "FanBar"
      "roblox"
    ];

    brews = [
      "mole"
      "opencode"
      #"rustup"
      #"ghidra"
    ];

    taps =
      map
        (name: {
          inherit name;
          trusted = true;
        })
        [
          "crmne/tap"
          "ViceVerse-cz/homebrew-serein"
        ];
  };
}
