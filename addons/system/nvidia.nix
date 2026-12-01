{ config, lib, ... }:

{
  options.addons.nvidia.enable = lib.mkEnableOption "NVIDIA drivers";

  config = lib.mkIf config.addons.nvidia.enable {
    hardware.nvidia = {
      modesetting.enable = true;
      powerManagement.enable = true;
      open = lib.mkDefault true;
      nvidiaSettings = true;
      package = lib.mkDefault config.boot.kernelPackages.nvidiaPackages.stable;
    };

    services.xserver.videoDrivers = [ "nvidia" ];

    home-manager.users.ebbe.wayland.windowManager.hyprland.settings.config.cursor.no_hardware_cursors =
      true;
  };
}
