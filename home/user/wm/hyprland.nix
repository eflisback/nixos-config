{
  pkgs,
  inputs,
  config,
  ...
}:

let
  gtkTheme = pkgs.adw-gtk3;
  gtkThemeName = "adw-gtk3-dark";
in
{
  imports = [ inputs.noctalia.homeModules.default ];

  xdg.configFile."systemd/user/graphical-session.target.wants/hyprpolkitagent.service".source =
    "${pkgs.hyprpolkitagent}/share/systemd/user/hyprpolkitagent.service";

  home.pointerCursor = {
    enable = true;
    name = "catppuccin-macchiato-blue-cursors";
    package = pkgs.catppuccin-cursors.macchiatoBlue;
    size = 24;
    gtk.enable = true;
  };

  gtk = {
    enable = true;

    cursorTheme = {
      name = "catppuccin-macchiato-blue-cursors";
      package = pkgs.catppuccin-cursors.macchiatoBlue;
    };

    theme = {
      name = gtkThemeName;
      package = gtkTheme;
    };

    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };

    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };

    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };

    gtk4.theme = config.gtk.theme;
  };

  qt = {
    enable = true;
    platformTheme.name = "gtk3";
    style.name = "adwaita-dark";
  };

  dconf.settings = {
    "org/gnome/desktop/interface".color-scheme = "prefer-dark";
  };

  home.packages = with pkgs; [
    adwaita-icon-theme
    hicolor-icon-theme
    nautilus
    gnome-calculator
    gnome-disk-utility
    hyprpicker
    wl-clipboard
    hyprshot
    bluetui
  ];

  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";

    # We rely on UWSM to manage the session.
    systemd.enable = false;

    # Each key renders as an hl.<key>(...) call; binds live in extraConfig below.
    settings = {
      env._args = [
        "NIXOS_OZONE_WL"
        "1"
      ];

      config = {
        xwayland.force_zero_scaling = true;

        general = {
          gaps_in = 2;
          gaps_out = 4;
          border_size = 1;
          col = {
            active_border = "rgba(88888888)";
            inactive_border = "rgba(00000088)";
          };
          resize_on_border = true;
        };

        input = {
          kb_layout = "se";
          follow_mouse = 1;
          accel_profile = "flat";
        };

        decoration = {
          rounding = 10;
          rounding_power = 2.5;
          shadow.enabled = false;
          blur = {
            enabled = true;
            brightness = 1.0;
            contrast = 1.0;
            noise = 0.01;

            vibrancy = 0.2;
            vibrancy_darkness = 0.5;

            passes = 4;
            size = 7;

            popups = true;
            popups_ignorealpha = 0.2;
          };
        };

        animations.enabled = true;

        misc = {
          disable_hyprland_logo = true;
          disable_splash_rendering = true;
          vrr = 1;
        };
      };

      animation = [
        {
          leaf = "border";
          enabled = true;
          speed = 2;
          bezier = "default";
        }
        {
          leaf = "fade";
          enabled = true;
          speed = 4;
          bezier = "default";
        }
        {
          leaf = "windows";
          enabled = true;
          speed = 3;
          bezier = "default";
          style = "popin 80%";
        }
        {
          leaf = "workspaces";
          enabled = true;
          speed = 2;
          bezier = "default";
          style = "slide";
        }
      ];

      # Kitty 0.49+ remembers "maximized" and re-requests it on every new window.
      window_rule = {
        name = "suppress-maximize";
        match.class = ".*";
        suppress_event = "maximize";
      };
    };

    extraConfig = ''
      local mod = "SUPER"

      -- Clear GDM's leftover ghost cursor via a DPMS cycle.
      hl.on("hyprland.start", function()
        hl.exec_cmd([[hyprctl dispatch 'hl.dsp.dpms({ action = "off" })' && sleep 1 && hyprctl dispatch 'hl.dsp.dpms({ action = "on" })']])
      end)

      hl.bind(mod .. " + Q", hl.dsp.window.close())
      hl.bind(mod .. " + F", hl.dsp.window.fullscreen())
      hl.bind(mod .. " + A", function()
        hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
        hl.dispatch(hl.dsp.window.resize({ x = 900, y = 600 }))
      end)

      hl.bind(mod .. " + Return", hl.dsp.exec_cmd("kitty"))
      hl.bind(mod .. " + W", hl.dsp.exec_cmd("firefox"))
      hl.bind(mod .. " + D", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))
      hl.bind(mod .. " + P", hl.dsp.exec_cmd("hyprpicker -a"))
      hl.bind(mod .. " + S", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"))
      hl.bind(mod .. " + L", hl.dsp.exec_cmd("noctalia msg session lock"))

      for _, dir in ipairs({ "left", "right", "up", "down" }) do
        hl.bind(mod .. " + " .. dir, hl.dsp.focus({ direction = dir }))
        hl.bind(mod .. " + SHIFT + " .. dir, hl.dsp.window.move({ direction = dir }))
      end

      for i = 1, 9 do
        hl.bind(mod .. " + " .. i, hl.dsp.focus({ workspace = i }))
        hl.bind(mod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
      end

      hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
      hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
      hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })

      hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
    '';
  };

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    # Runtime deps of the mpvpaper plugin (ffmpeg extracts the static/lock frame).
    extraPackages = with pkgs; [
      mpvpaper
      mpv
      ffmpeg
      socat
    ];
    settings = {
      plugins = {
        enabled = [ "noctalia/mpvpaper" ];
        source = [
          {
            name = "official";
            kind = "path";
            location = "${inputs.noctalia-plugins}";
            enabled = true;
          }
        ];
      };
      plugin_settings."noctalia/mpvpaper".video_directory =
        "/home/ebbe/nixos-config/assets/wallpapers";
      shell = {
        font_family = "JetBrainsMono Nerd Font";
        telemetry_enabled = false;
        avatar_path = "/var/lib/AccountsService/icons/ebbe";
      };
      theme = {
        mode = "dark";
        source = "builtin";
        builtin = "Catppuccin";
      };
      bar.main = {
        position = "top";
        margin_edge = 4;
        margin_ends = 4;
        background_opacity = 0.8;
        radius = 10;
        shadow = false;
        start = [
          "launcher"
          "cpu"
          "active_window"
        ];
        center = [ "workspaces" ];
        end = [
          "tray"
          "volume"
          "clock"
          "control-center"
        ];
      };
      wallpaper = {
        enabled = true;
        directory = "/home/ebbe/nixos-config/assets/wallpapers";
        transition = [ "fade" ];
        transition_duration = 1000;
      };
      location = {
        auto_locate = false;
        address = "Lund, Sweden";
      };
    };
  };
}
