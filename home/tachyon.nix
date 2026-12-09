{ inputs, pkgs, ... }:
{
  imports = [ inputs.tachyon.homeManagerModules.default ];

  programs.tachyon.enable = true;

  # Binaries the Hyprland config calls by name.
  home.packages = with pkgs; [
    lxqt.pavucontrol-qt
    playerctl
    easyeffects
    ffmpeg
    wireplumber
    libdbusmenu-gtk3

    brightnessctl
    ddcutil

    bc
    ripgrep
    cliphist
    eza
    curl
    wget
    jq
    file
    psmisc
    util-linux
    xdg-user-dirs
    xdg-utils

    wl-clipboard
    hyprpicker
    nwg-displays
    libnotify

    kdePackages.kimageformats

    pulseaudio
    slurp
    grim

    upower
    wtype
    ydotool

    fuzzel
    glib
    imagemagick
    libqalculate

    libsecret
    networkmanager
  ];
}
