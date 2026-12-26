{ primaryUser, ... }:
{
  homebrew = { #manualy install homebrew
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
