{config, ...}: {
  programs.kitty = {
    font.name = "ProggyClean Nerd Font Mono";
    font.size = 14;
    shellIntegration.mode = "no-cursor";
    keybindings = {
      "ctrl+backspace" = "send_text all \\x1b\\x7f";
      "ctrl+plus" = "change_font_size all +2.0";
      "ctrl+equal" = "change_font_size all +2.0";
      "ctrl+minus" = "change_font_size all -2.0";
      "ctrl+0" = "change_font_size all 0";
    };
    settings = {
      cursor_shape = "block";
      background_opacity = "1";
      cursor_blink_interval = "1";
      confirm_os_window_close = 0;
      placement_strategy = "center";
    };
    extraConfig = ''
      background            #131313
      foreground            #d6dae4
      cursor                #b9b9b9
      selection_background  #1f1f1f
      color0                #1f1f1f
      color8                #d6dae4
      color1                #f71118
      color9                #de342e
      color2                #2cc55d
      color10               #1dd260
      color3                #ecb90f
      color11               #f2bd09
      color4                #2a84d2
      color12               #0f80d5
      color5                #4e59b7
      color13               #524fb9
      color6                #0f80d5
      color14               #0f7cda
      color7                #d6dae4
      color15               #ffffff
      selection_foreground #131313
    '';
  };
}
