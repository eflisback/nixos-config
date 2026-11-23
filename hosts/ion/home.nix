{ lib, ... }:

{
  imports = [
    ../../home/common.nix
  ];

  addons.productivity.enable = true;
  addons.social.enable = true;

  programs.noctalia.settings.wallpaper.default.path =
    "/home/ebbe/nixos-config/assets/wallpapers/abstract.jpg";

  programs.noctalia.settings.bar.main.end = lib.mkForce [
    "tray"
    "battery"
    "volume"
    "clock"
    "control-center"
  ];

  wayland.windowManager.hyprland.settings = {
    monitor = [
      {
        output = "HDMI-A-1";
        mode = "1920x1080@60";
        position = "0x0";
        scale = "1";
      }
      {
        output = "eDP-1";
        mode = "1920x1200@60";
        position = "1920x0";
        scale = "1.5";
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
        monitor = "HDMI-A-1";
        default = true;
      }
      {
        workspace = "9";
        monitor = "eDP-1";
        default = true;
      }
    ];
  };
}
