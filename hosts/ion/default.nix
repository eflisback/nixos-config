{
  imports = [
    ./hardware-configuration.nix
  ];

  addons.work.enable = true;
  addons.printing.enable = true;
  addons.docker.enable = true;
  addons.steam.enable = true;
  addons.vpn.enable = true;

  networking.hostName = "ion";
  networking.firewall.allowedTCPPorts = [ 4173 ];

  system.stateVersion = "25.05";
}
