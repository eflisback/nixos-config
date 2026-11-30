{
  imports = [
    ../../home/common.nix
  ];

  addons.productivity.enable = true;
  addons.games.enable = true;
  addons.media.enable = true;
  addons.social.enable = true;
  addons.autoSuspend.enable = true;
  addons.mpvpaper = {
    enable = true;
    source = "/home/ebbe/nixos-config/assets/wallpapers/bmw-m2-rain.mp4";
  };

  programs.noctalia.settings.wallpaper.default.path =
    "/home/ebbe/nixos-config/assets/wallpapers/hail_mary.jpg";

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
