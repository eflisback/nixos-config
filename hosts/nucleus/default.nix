{
  imports = [
    ./hardware-configuration.nix
  ];

  addons.secureboot.enable = true;
  addons.steam.enable = true;
  addons.work.enable = true;
  addons.docker.enable = true;
  addons.vpn.enable = true;
  addons.kdeconnect.enable = true;

  networking.hostName = "nucleus";

  system.stateVersion = "25.05";
}
