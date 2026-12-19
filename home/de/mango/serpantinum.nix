{pkgs, ...}: {
  imports = [../../themes/serpantinum/default.nix];

  wayland.windowManager.mango = {
    extraConfig = ''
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
        "QSG_RENDER_LOOP,threaded"
      ];
      animations = 0;
      layer_animations = 0;

      animation_type_open = "zoom";
      animation_type_close = "zoom";
      layer_animation_type_open = "zoom";
      layer_animation_type_close = "fade";

      animation_fade_in = 1;
      animation_fade_out = 1;

      zoom_initial_ratio = 0.6;
      zoom_end_ratio = 0.8;

      animation_duration_move = 450;
      animation_duration_open = 350;
      animation_duration_tag = 350;
      animation_duration_close = 250;
      animation_duration_focus = 150;

      gap_inner_horizontal = 0;
      gap_inner_vertical = 0;
      gap_outer_horizontal = 0;
      gap_outer_vertical = 0;
      # gap_inner_horizontal = 0;
      # gap_inner_vertical = 0;
      # gap_outer_horizontal = 0;
      # gap_outer_vertical = 0;

      root_color = "0x00000000";

      shadow_only_floating = 0;
      shadows_position_x = 0;
      shadows_position_y = 0;
      group_bar_decorate_border_width = 2;
      group_bar_height = 16;
      group_bar_decorate_corner_radius = 0;
      group_bar_decorate_font_desc = "JetBrainsMono Bold 8";

      blur = 0;
      blur_layer = 0;
      blur_optimized = 0;
      blur_params_radius = 2;
      blur_params_num_passes = 1;
      blur_params_noise = 0.0;
      blur_params_brightness = 1.0;
      blur_params_contrast = 1.0;
      blur_params_saturation = 1.3;

      # focused_opacity = 0.88;
      # unfocused_opacity = 0.78;

      border_radius = 0;
      border_px = 0;
      focus_color = "0xFFFFFF66";
      border_color = "0xFFFFFF22";

      shadows = 1;
      shadows_size = 20;
      shadows_blur = 12;
      shadows_color = "0x00000050";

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
        "SUPER,o,spawn,serpantinum lock"
        "NONE,Pause,spawn,serpantinum volume mic-toggle"
        "SUPER,a,spawn,serpantinum msg toggle launcher"
        "SUPER,Page_Up,spawn,serpantinum volume raise"
        "SUPER,Page_Down,spawn,serpantinum volume lower"
        "NONE,Print,spawn,serpantinum screenshot"
        "SUPER+CTRL,w,spawn,serpantinum msg toggle wallpaper"
      ];

      exec_once = [
        "serpantinumd start"
      ];
    };
  };
}
