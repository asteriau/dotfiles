{ pkgs, lib, ... }:
let
  settings = {
    main = {
      term = "xterm-256color";
      title = "foot";
      font = "JetBrainsMono Nerd Font:size=12:style=Light";
      font-bold = "JetBrainsMono Nerd Font:size=12:style=Medium";
      line-height = "24px";
      letter-spacing = 0;
      dpi-aware = "no";
      pad = "32x27";
      bold-text-in-bright = "no";
    };

    scrollback.lines = 10000;

    cursor = {
      style = "beam";
      blink = "no";
      beam-thickness = 1.5;
    };

    key-bindings = {
      scrollback-up-page = "Page_Up";
      scrollback-down-page = "Page_Down";
      clipboard-copy = "Control+c";
      clipboard-paste = "Control+v";
      search-start = "Control+f";
      font-increase = "Control+plus Control+equal Control+KP_Add";
      font-decrease = "Control+minus Control+KP_Subtract";
      font-reset = "Control+0 Control+KP_0";
    };

    search-bindings = {
      cancel = "Escape";
      find-prev = "Shift+F3";
      find-next = "F3 Control+G";
      delete-prev-word = "Control+BackSpace";
    };

    # Ctrl+Shift+C sends ^C since Ctrl+C is copy above
    text-bindings."\\x03" = "Control+Shift+c";

    # Paradise, the shell's palette; foot picks the section by the desktop's colour scheme
    colors-dark = paradise;
    colors-light = paradise;
  };
  paradise = {
    foreground = "e8e3e3";
    background = "151515";
    regular0 = "151515";
    regular1 = "b66467";
    regular2 = "8c977d";
    regular3 = "d9bc8c";
    regular4 = "8da3b9";
    regular5 = "a988b0";
    regular6 = "8aa6a2";
    regular7 = "e8e3e3";
    bright0 = "424242";
    bright1 = "b66467";
    bright2 = "8c977d";
    bright3 = "d9bc8c";
    bright4 = "8da3b9";
    bright5 = "a988b0";
    bright6 = "8aa6a2";
    bright7 = "e8e3e3";
    selection-foreground = "e8e3e3";
    selection-background = "424242";
  };
in
{
  home.packages = [ pkgs.foot ];

  xdg.configFile."foot/foot.ini".text = lib.generators.toINI { } settings;
}
