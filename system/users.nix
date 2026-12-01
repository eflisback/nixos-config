{ pkgs, ... }:

{
  users.users.ebbe = {
    isNormalUser = true;
    description = "Ebbe Flisbäck";
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "audio"
      "networkmanager"
    ];
  };

  # GDM reads the login avatar from AccountsService.
  systemd.tmpfiles.rules =
    let
      icon = "/var/lib/AccountsService/icons/ebbe";
      userFile = pkgs.writeText "accountsservice-ebbe" ''
        [User]
        Icon=${icon}
      '';
    in
    [
      "C+ ${icon} - - - - ${../assets/avatar.jpg}"
      "z ${icon} 0444 root root -"
      "C+ /var/lib/AccountsService/users/ebbe - - - - ${userFile}"
      "z /var/lib/AccountsService/users/ebbe 0600 root root -"
    ];
}
