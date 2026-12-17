{ inputs, pkgs, ... }:
{
  home.packages = with pkgs; [
    # default latency sometimes crackles
    (inputs.nix-gaming.packages.${stdenv.hostPlatform.system}.osu-lazer-bin.override {
      pipewire_latency = "128/48000";
      # Its sandbox hides /etc/egl, where NVIDIA looks for its Wayland plugin;
      # without it osu! renders on the CPU (llvmpipe)
      command_prefix = "${coreutils}/bin/env __EGL_EXTERNAL_PLATFORM_CONFIG_DIRS=/run/opengl-driver/share/egl/egl_external_platform.d ${gamemode}/bin/gamemoderun";
    })
    prismlauncher
    protontricks
    wineWow64Packages.wayland
    winetricks
  ];
}
