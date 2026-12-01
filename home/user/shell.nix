{ config, ... }:

{
  programs.zsh = {
    enable = true;
    dotDir = "${config.xdg.configHome}/zsh";
    enableCompletion = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      update = "nix flake update --flake ~/nixos-config";
      config = "codium ~/nixos-config 2>/dev/null";
      sdn = "shutdown -h now";
      rbt = "reboot";

      ls = "eza --icons always";
      ll = "eza -bhl --icons --group-directories-first";
      la = "eza -abhl --icons --group-directories-first";
      lt = "eza --tree --level=2 --icons";

      code = "codium 2>/dev/null";
    };

    initContent = ''
      rebuild() {
        sudo nixos-rebuild "$1" --flake "$2"
      }
    '';

    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "sudo"
      ];
      theme = "robbyrussell";
    };
  };

  programs.zoxide.enable = true;

  programs.eza = {
    enable = true;
    # HM's eza aliases would clash with the ones above.
    enableZshIntegration = false;
  };
}
