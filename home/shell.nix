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
        set_color $fish_color_cwd
        echo -n (prompt_pwd)
        set_color normal
        echo -n ' > '
      '';
    };
  };

  programs = {
    fzf.enable = true;
    eza.enable = true;
    bat.enable = true;
    zoxide.enable = true;
  };
}
