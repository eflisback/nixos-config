{
  imports = [
    ../../home/common.nix
  ];

  addons.productivity.enable = true;
  addons.games.enable = true;
  addons.media.enable = true;
  addons.social.enable = true;
  addons.autoSuspend.enable = true;

  programs.noctalia.settings = {
    wallpaper.default.path = "/home/ebbe/nixos-config/assets/wallpapers/hail_mary.jpg";
    # Transitions animate a desktop snapshot, which freezes the video wallpaper.
    lockscreen.transition = [ ];
    # Max 6 tiles; video picker replaces power_profile.
    control_center.shortcuts = map (type: { inherit type; }) [
      "wifi"
      "bluetooth"
      "caffeine"
      "nightlight"
      "notification"
      "noctalia/mpvpaper:shortcut"
    ];
  };

  wayland.windowManager.hyprland.settings = {
    monitor = [
      {
        output = "DP-2";
        mode = "2560x1440@200";
        position = "0x0";
        scale = "1";
      }
      {
        output = "DP-3";
        mode = "2560x1440@200";
        position = "2560x0";
        scale = "1";
      }
      {
        output = "";
        mode = "preferred";
        position = "auto";
        scale = "1";
      }
    ];
    workspace_rule = [
      {
        workspace = "1";
        monitor = "DP-2";
        default = true;
      }
    ];
  };
}
