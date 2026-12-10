{ inputs, pkgs, ... }:
{
  imports = [ inputs.tachyon.homeManagerModules.default ];

  programs.tachyon.enable = true;

  # Binaries the Hyprland config calls by name.
  home.packages = with pkgs; [
    lxqt.pavucontrol-qt
    playerctl
    easyeffects
    wireplumber
    brightnessctl
    bc
    cliphist
    jq
    grim
    wl-clipboard
    xdg-user-dirs
    hyprpicker
    nwg-displays
    libnotify
  ];
}
