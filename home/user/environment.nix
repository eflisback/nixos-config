let
  # Set for login shells and for systemd --user, which UWSM runs the session under.
  waylandEnv = {
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
  };
in
{
  xdg.enable = true;

  home.sessionVariables = waylandEnv // {
    BROWSER = "firefox";
    EDITOR = "codium";
    TERMINAL = "kitty";
  };

  systemd.user.sessionVariables = waylandEnv;
}
