{
  # Tachyon locks, blanks and suspends on idle itself; hypridle only turns
  # logind's lock requests (loginctl lock-session, before sleep) into its lock
  # and turns the screens back on after sleep.
  services.hypridle = {
    enable = true;
    settings.general = {
      lock_cmd = "hyprctl dispatch 'hl.dsp.global(\"tachyon:lock\")'";
      before_sleep_cmd = "loginctl lock-session";
      after_sleep_cmd = "sleep 2 && hyprctl dispatch 'hl.dsp.dpms({ action = \"enable\" })'";
      inhibit_sleep = 3;
    };
  };
}
