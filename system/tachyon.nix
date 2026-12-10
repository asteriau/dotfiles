{ profile, ... }:
{
  # ddcutil external-monitor brightness (i2c-dev module is loaded by the host)
  hardware.i2c.enable = true;

  users.users.${profile.user}.extraGroups = [
    "i2c"
    "video"
  ];
}
