{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.addons.mpvpaper;
in
{
  options.addons.mpvpaper = {
    enable = lib.mkEnableOption "video wallpaper via mpvpaper";

    source = lib.mkOption {
      type = lib.types.path;
      description = "Video file to play as the wallpaper.";
    };

    output = lib.mkOption {
      type = lib.types.str;
      default = "*";
      description = "Output to draw on, or \"*\" for all outputs.";
    };

    mpvOptions = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [
        "no-audio"
        "loop"
        "hwdec=auto"
        "panscan=1.0"
      ];
      description = "Options forwarded to mpv.";
    };
  };

  config = lib.mkIf cfg.enable {
    # Noctalia's own wallpaper would sit on the same background layer.
    programs.noctalia.settings.wallpaper.enabled = lib.mkForce false;

    systemd.user.services.mpvpaper = {
      Unit = {
        Description = "Video wallpaper";
        PartOf = [ "graphical-session.target" ];
        After = [ "graphical-session.target" ];
      };

      Service = {
        ExecStart = lib.escapeShellArgs [
          (lib.getExe pkgs.mpvpaper)
          "--auto-pause"
          "--auto-mode"
          "FULL"
          "--mpv-options"
          (lib.concatStringsSep " " cfg.mpvOptions)
          cfg.output
          "${cfg.source}"
        ];
        Restart = "on-failure";
      };

      Install.WantedBy = [ "graphical-session.target" ];
    };
  };
}
