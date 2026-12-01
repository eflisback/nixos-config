{
  programs.kitty = {
    enable = true;
    themeFile = "Catppuccin-Macchiato";
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 12;
    };
    settings = {
      bold_font = "auto";
      italic_font = "auto";
      bold_italic_font = "auto";
      mouse_hide_wait = "2.0";
      cursor_shape = "block";
      url_style = "dotted";
      confirm_os_window_close = 0;
      enable_audio_bell = "no";
      background_opacity = "0.8";
      window_padding_width = 12;
      window_padding_height = "8";

      # Overrides on top of the Catppuccin theme.
      background = "#30243a";
      wayland_titlebar_color = "#24273A";
    };
  };
}
