{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    bat
    btop
    fzf
    git
    gnumake
    lm_sensors
    fastfetch
    neovim
    ripgrep
    tldr
    unzip
    openssl
    openssl.dev
    pkg-config
    wget
    zip
    sbctl
    tree
    cowsay
    sl
    woeusb
    lolcat
    imagemagick
  ];
}
