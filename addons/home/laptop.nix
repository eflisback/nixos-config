{ config, lib, ... }:

{
  options.addons.laptop.enable = lib.mkEnableOption "laptop-specific desktop tweaks";

  config = lib.mkIf config.addons.laptop.enable {
    programs.noctalia.settings.bar.main.end = [
      "tray"
      "battery"
      "volume"
      "clock"
      "control-center"
    ];
  };
}
