{
  services = {
    dbus.enable = true;
    openssh.enable = true;

    xserver = {
      enable = true;
      xkb.layout = "se";
    };

    power-profiles-daemon.enable = true;
    upower.enable = true;

    tailscale.enable = true;
  };
}
