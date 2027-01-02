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
      "opencode-desktop"

      # Gaming
      "roblox"
      "prismlauncher"

      "storyforge"
      "dotnet-runtime"
    ];

    brews = [
      "mole"
      "ollama"
      #"rustup"
      #"ghidra"
    ];

    taps = map (name: { inherit name; trusted = true; }) [
      "crmne/tap"
      "ViceVerse-cz/homebrew-serein"
      "lovelesscodes/tap"
    ];
  };
}
