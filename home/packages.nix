{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # Development
    gh
    just

    # Terminal utilities
    fd
    ripgrep
    tree

    # Languages and toolchains
    cmake
    python3
    uv

    # Media and metadata
    exiftool
    ffmpeg
  ];
}
