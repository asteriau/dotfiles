{
  # Tachyon locks, blanks and suspends on idle itself; hypridle only turns
  # logind's lock requests (loginctl lock-session, before sleep) into its lock.
  services.hypridle = {
    enable = true;
    settings.general = {
      lock_cmd = "hyprctl dispatch 'hl.dsp.global(\"tachyon:lock\")'";
      before_sleep_cmd = "loginctl lock-session";
      inhibit_sleep = 3;
    };
  };
}
