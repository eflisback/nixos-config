{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  services.displayManager.defaultSession = "hyprland-uwsm";

  services.gnome.gnome-keyring.enable = true;
}
