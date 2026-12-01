{ config, lib, ... }:

let
  # Points at the checkout, not the store, so the video picker sees new files without a rebuild.
  dir = "${config.home.homeDirectory}/nixos-config/assets/wallpapers";
in
{
  options.desktop.wallpaper = lib.mkOption {
    type = lib.types.str;
    example = "abstract.jpg";
    description = "Default wallpaper, as a file name in assets/wallpapers.";
  };

  config.programs.noctalia.settings = {
    wallpaper = {
      enabled = true;
      directory = dir;
      default.path = "${dir}/${config.desktop.wallpaper}";
      transition = [ "fade" ];
      transition_duration = 1000;
    };
    plugin_settings."noctalia/mpvpaper".video_directory = dir;
  };
}
