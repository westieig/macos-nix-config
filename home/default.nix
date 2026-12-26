{ primaryUser, ... }:
{
  imports = [
    # Core
    ./packages.nix
    ./shell.nix
    # Configurations
    ./programs/git.nix
  ];

  home = {
    username = primaryUser;
    stateVersion = "26.05";

    file.".hushlogin".text = "";
  };

  home.sessionVariables = {
    EDITOR = "zed";
    VISUAL = "zed";
  };
}
