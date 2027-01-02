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
    bat

    # Languages and toolchains
    cmake
    python3
    uv
    nil
    nixd

    # Media and metadata
    exiftool
    ffmpeg

    # Apps
    qbittorrent
  ];
}
