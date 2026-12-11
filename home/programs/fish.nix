{
  programs.fish = {
    enable = true;

    interactiveShellInit = ''
      set fish_greeting

      function starship_transient_prompt_func
          echo
          starship module character
      end
      if test "$TERM" != "linux"
          starship init fish | source
          enable_transience
      end

      alias clear "printf '\033[2J\033[3J\033[1;1H'"
      alias celar "printf '\033[2J\033[3J\033[1;1H'"
      alias claer "printf '\033[2J\033[3J\033[1;1H'"
      if test "$TERM" != "linux"
          alias ls 'eza --icons=auto'
      end
    '';
  };
}
