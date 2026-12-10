{ inputs, pkgs, ... }:
{
  imports = [ inputs.hyprland.nixosModules.default ];

  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  # Hyprland resolves the real path of hyprland.lua and sets Lua's package.path
  # next to it, so hyprland/ must be a real sibling in the same store directory.
  environment.etc."xdg/hypr".source = pkgs.runCommand "tachyon-hypr" { } ''
    mkdir -p $out
    cp ${./hyprland.lua} $out/hyprland.lua
    cp -r ${./hyprland} $out/hyprland
  '';
}
