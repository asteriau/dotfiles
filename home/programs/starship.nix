{
  programs.starship = {
    enable = true;
    enableFishIntegration = false;
    settings = {
      add_newline = true;
      format = "$directory$git_branch$git_status$nix_shell$character";
      right_format = "$cmd_duration";

      directory = {
        format = "[$path]($style) ";
        style = "none";
        truncation_length = 3;
        truncate_to_repo = true;
        read_only = "";
      };

      git_branch = {
        format = "[$branch]($style) ";
        style = "#9a9595";
      };

      git_status = {
        format = "([$all_status$ahead_behind]($style) )";
        style = "#9a9595";
        staged = "✓";
        modified = "✶";
        deleted = "✗";
        stashed = "≡";
        untracked = "?";
        renamed = "»";
        ahead = "⇡";
        behind = "⇣";
        diverged = "⇕";
        conflicted = "[=](red)";
      };

      nix_shell = {
        format = "[nix]($style) ";
        style = "blue";
        heuristic = false;
      };

      character = {
        success_symbol = "[›](#9a9595)";
        error_symbol = "[›](red)";
      };

      cmd_duration = {
        min_time = 2000;
        format = "[$duration]($style)";
        style = "#9a9595";
      };
    };
  };
}
