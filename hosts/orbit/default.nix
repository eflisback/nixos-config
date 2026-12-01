{
  imports = [
    ./hardware-configuration.nix
  ];

  addons.steam.enable = true;
  addons.work.enable = true;
  addons.docker.enable = true;
  addons.vpn.enable = true;
  addons.kdeconnect.enable = true;

  networking.hostName = "orbit";

  system.stateVersion = "25.05";
}
