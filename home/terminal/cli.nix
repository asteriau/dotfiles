{ pkgs, ... }:
{
  home.packages = with pkgs; [
    chafa
    curl
    duf
    dust
    eza
    fd
    ffmpeg
    file
    imagemagick
    jaq
    nitch
    psmisc
    ripdrag
    ripgrep
    sshfs
    unrar
    unzip
    util-linux
    wget
    xdg-utils
    zip
  ];

  home.sessionVariables = {
    MANPAGER = "sh -c 'col -bx | bat -l man -p'";
    MANROFFOPT = "-c";
  };

  programs = {
    bat = {
      enable = true;
      config.pager = "less -FR";
    };

    btop.enable = true;

    skim = {
      enable = true;
      enableFishIntegration = true;
      defaultCommand = "rg --files --hidden";
      changeDirWidgetOptions = [
        "--preview 'eza --icons --git --color always -T -L 3 {} | head -200'"
        "--exact"
      ];
    };

    zoxide.enable = true;
  };
}
