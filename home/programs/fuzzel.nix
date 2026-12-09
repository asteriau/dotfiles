{
  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        font = "Google Sans Flex:weight=medium";
        terminal = "foot";
        prompt = ''">>  "'';
        layer = "overlay";
      };

      colors = {
        background = "151515ff";
        text = "e8e3e3ff";
        prompt = "9a9595ff";
        placeholder = "6f6b6bff";
        input = "e8e3e3ff";
        match = "8da3b9ff";
        selection = "262626ff";
        selection-text = "e8e3e3ff";
        selection-match = "8da3b9ff";
        border = "4a4644ff";
      };

      border = {
        radius = 17;
        width = 1;
      };

      dmenu.exit-immediately-if-empty = "yes";
    };
  };
}
