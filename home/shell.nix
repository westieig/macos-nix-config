{ config, ... }:

{
  programs.fish = {
    enable = true;

    shellAliases = {
      la = "eza -la";
      nixcfg = "just --justfile ${config.home.homeDirectory}/.config/nix/Justfile";
    };

    interactiveShellInit = ''
      set -g fish_greeting
    '';

    functions = {
      fish_prompt = ''
        echo -n (prompt_pwd)
        echo -n ' > '
      '';
    };
  };

  programs = {
    fzf.enable = true;
    eza.enable = true;
    zoxide.enable = true;
  };
}
