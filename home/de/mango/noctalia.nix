{pkgs, ...}: {
  imports = [../../themes/noctalia/default.nix];

  wayland.windowManager.mango = {
    extraConfig = ''
      source=./noctalia.conf

      animation_curve_open=0.46,1.0,0.29,0.99
      animation_curve_move=0.46,1.0,0.29,0.99
      animation_curve_tag=0.46,1.0,0.29,0.99
      animation_curve_close=0.46,1.0,0.29,0.99
      animation_curve_focus=0.46,1.0,0.29,0.99
      animation_curve_opacity_fade_in=0.46,1.0,0.29,0.99
      animation_curve_opacity_fade_out=0.5,0.5,0.5,0.5
    '';
    settings = {
      env = [
        "QT_QPA_PLATFORMTHEME,qt6ct"
      ];
      animations = 1;
      layer_animations = 1;

      animation_type_open = "zoom";
      animation_type_close = "zoom";
      layer_animation_type_open = "zoom";
      layer_animation_type_close = "fade";

      animation_fade_in = 1;
      animation_fade_out = 1;

      zoom_initial_ratio = 0.6;
      zoom_end_ratio = 0.8;

      animation_duration_move = 90;
      animation_duration_open = 250;
      animation_duration_tag = 200;
      animation_duration_close = 350;
      animation_duration_focus = 50;

      gap_inner_horizontal = 0;
      gap_inner_vertical = 0;
      gap_outer_horizontal = 8;
      gap_outer_vertical = 6;
      # gap_inner_horizontal = 0;
      # gap_inner_vertical = 0;
      # gap_outer_horizontal = 0;
      # gap_outer_vertical = 0;

      border_px = 1;
      # focus_color = "0xFFFFFFFF";
      # border_color = "0x000000FF";
      # root_color = "0x00000000";

      border_radius = 0;

      shadows = 0;
      #layer_shadows = 0;
      shadow_only_floating = 0;
      shadows_size = 4;
      shadows_blur = 1;
      shadows_position_x = 0;
      shadows_position_y = 0;
      shadows_color = "0x00000060";

      group_bar_decorate_border_width = 2;
      group_bar_height = 16;
      group_bar_decorate_corner_radius = 0;
      group_bar_decorate_font_desc = "JetBrainsMono Bold 8";

      blur = 0;
      blur_layer = 0;
      blur_optimized = 0;
      blur_params_radius = 0.85;
      blur_params_num_passes = 1;
      blur_params_noise = 0.3;
      blur_params_brightness = 1.0;
      blur_params_contrast = 1.0;
      blur_params_saturation = 1.3;

      tab_bar_height = 16;
      tab_bar_decorate_font_desc = "JetBrainsMono Bold 8";
      title_message_bar_height = 0;

      tab_bar_decorate_border_width = 0;
      tab_bar_decorate_corner_radius = 0;

      # monocle_no_gap = 1;
      # monocle_no_border = 1;

      tab_bar_decorate_fg_color = "0xFFFFFFFF";
      tab_bar_decorate_bg_color = "0x000000FF";
      tab_bar_decorate_border_color = "0x000000FF";

      bind = [
        "SUPER,o,spawn,noctalia msg session lock"
        "NONE,Pause,spawn,noctalia msg mic-mute"
        "SUPER,semicolon,spawn_shell,noctalia msg panel-toggle launcher \"/emo \""
        "SUPER,i,spawn_shell,noctalia msg panel-toggle launcher \"/calc \""
        "SUPER,a,spawn,noctalia msg panel-toggle launcher"
        "SUPER,Page_Up,spawn,noctalia msg volume-up"
        "SUPER,Page_Down,spawn,noctalia msg volume-down"
        "NONE,Print,spawn,noctalia msg screenshot-region"
        "SUPER,Insert,spawn,noctalia msg panel-toggle ezequiel/mango_layouts:panel"
        #"SUPER+CTRL,w,spawn,noctalia msg panel-toggle nomadcxx/gslapper:picker"
        "SUPER+CTRL,w,spawn,noctalia msg panel-toggle noctalia/mpvpaper:picker"
      ];

      exec_once = [
        "noctalia"
      ];
    };
  };
}
