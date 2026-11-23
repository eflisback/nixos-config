{
  imports = [
    ../../home/common.nix
  ];

  addons.productivity.enable = true;
  addons.games.enable = true;
  addons.media.enable = true;
  addons.social.enable = true;
  addons.autoSuspend.enable = true;

  programs.noctalia.settings.wallpaper.default.path =
    "/home/ebbe/nixos-config/assets/wallpapers/field_of_fire.jpg";

  wayland.windowManager.hyprland.settings = {
    config.cursor.no_hardware_cursors = true;

    monitor = [
      {
        output = "eDP-1";
        mode = "1920x1080@120";
        position = "0x0";
        scale = "1";
      }
      {
        output = "HDMI-A-1";
        mode = "2560x1440@59.95";
        position = "1920x0";
        scale = "1.25";
      }
      {
        output = "";
        mode = "preferred";
        position = "auto";
        scale = "1";
      }
    ];
  };

}
