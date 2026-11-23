{ pkgs, lib, ... }:

{
  imports = [
    ../../home/common.nix
  ];

  addons.productivity.enable = true;
  addons.games.enable = true;
  addons.media.enable = true;
  addons.social.enable = true;
  addons.autoSuspend.enable = true;

  home.packages = [ pkgs.qsynth ];

  programs.noctalia.settings.wallpaper.default.path =
    "/home/ebbe/nixos-config/assets/wallpapers/endurance.jpg";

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
        output = "eDP-1";
        mode = "1920x1200@60";
        position = "0x0";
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
        monitor = "eDP-1";
        default = true;
      }
    ];
  };
}
