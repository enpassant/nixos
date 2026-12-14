{ pkgs, pkgs-unstable, config, username, userSet, ... }:

let
  inherit (userSet) browser flakeDir;
in {
  # Install Packages For The User
  home.packages = with pkgs; [
    pkgs."${browser}"
    ghostty chafa
    swaybg shotman
    libsixel
    # vim-full neovim nodejs-slim
    lazygit
    fzf atuin dust
    wl-clipboard xclip
    wlogout
    gotop htop bottom
    mpc pavucontrol
    aerc pandoc
    marksman
    rofi
    libnotify
    mc
    exiftool
    jq file bat
    tldr fastfetch
    keepassxc
    font-awesome
    swayidle swaylock
    nerd-fonts.jetbrains-mono
    cmatrix
    brightnessctl
    jetbrains.pycharm
    (python313.withPackages(ppkgs: [ppkgs.biopython]))
    texliveFull
    xwayland-satellite
    xdg-desktop-portal-gnome
    blesh
    vscode
    iwe graphviz
  ];
}
