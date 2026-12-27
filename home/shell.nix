{ config, ... }:
{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    autocd = true;

    shellAliases = {
      la = "eza -la";
      nixcfg = "just --justfile ${config.home.homeDirectory}/.config/nix/Justfile";
    };
  };

  programs = {
    fzf.enable = true;
    eza.enable = true;
    bat.enable = true;
    zoxide.enable = true;
  };
}
