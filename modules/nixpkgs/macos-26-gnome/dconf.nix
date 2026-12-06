let
  # Raw GVariant literal. Values are copied verbatim from the
  # MacOS-26-Gnome dconf dump, so the schema type is preserved exactly.
  #
  # `type` is reported as `v` so home-manager's gvariant merge does not try to
  # merge dictionaries/arrays (`a...`) as Nix lists. The real type is only used
  # for the textual annotation that dconf parses.
  raw = type: value: {
    _type = "gvariant";
    type = "v";
    __toString = _: "@${type} ${toString value}";
  };
in {
  "org/gnome/shell/extensions/appindicator" = {
    "compact-mode-enabled" = raw "b" "true";
    "icon-brightness" = raw "d" "0.0";
    "icon-contrast" = raw "d" "0.0";
    "icon-opacity" = raw "i" "240";
    "icon-saturation" = raw "d" "0.0";
    "icon-size" = raw "i" "0";
    "legacy-tray-enabled" = raw "b" "true";
    "tray-pos" = raw "s" "'right'";
  };
  "org/gnome/shell/extensions/blur-my-shell" = {
    "pipelines" = raw "a{sa{sv}}" "{'pipeline_default': {'name': <'Default'>, 'effects': <[<{'type': <'dual_kawase_blur'>, 'id': <'effect_000000000000'>, 'params': <{'unscaled_radius': <64>, 'brightness': <1>}>}>]>}, 'pipeline_liquid_glass': {'name': <'Liquid Glass'>, 'effects': <[<{'type': <'luminosity'>, 'id': <'effect_liquid_glass_luminosity'>, 'params': <{'saturation_multiplicator': <1.1699999999999999>, 'contrast_center': <0.5>, 'brightness_shift': <0>, 'contrast': <1>, 'brightness_multiplicator': <1>}>}>, <{'type': <'refraction'>, 'id': <'effect_liquid_glass_refraction'>, 'params': <{'tint': <0.10000000000000001>, 'strength': <1>, 'blur_radius': <0>, 'edge_size': <32>, 'falloff': <1.25>, 'refraction_style': <0.029999999999999999>, 'gloss': <1>, 'texture_repeat': <0>, 'rim_width': <4.7999999999999998>, 'fresnel_angle': <0>, 'fresnel_width': <1.5>, 'backdrop_zoom': <1>, 'rgb_fringing': <0.13>, 'specular_strength': <0.14999999999999999>, 'shadow': <0.29999999999999999>, 'fresnel_two_sided': <false>, 'edge_shadow': <0.69999999999999996>, 'edge_glow': <0.5>, 'tint_color': <(0.0, 0.0, 0.0, 0.28043478727340698)>, 'reach': <25>}>}>, <{'type': <'noise'>, 'id': <'effect_liquid_glass_noise'>, 'params': <{'noise': <0>, 'lightness': <0>}>}>]>}, 'pipeline_vapor_glass': {'name': <'Vapor Glass'>, 'effects': <[<{'type': <'luminosity'>, 'id': <'effect_vapor_glass_luminosity'>, 'params': <{'saturation_multiplicator': <1.1000000000000001>}>}>, <{'type': <'wave'>, 'id': <'effect_vapor_glass_wave'>, 'params': <@a{sv} {}>}>, <{'type': <'refraction'>, 'id': <'effect_vapor_glass_refraction'>, 'params': <{'tint': <0>}>}>, <{'type': <'noise'>, 'id': <'effect_vapor_glass_noise'>, 'params': <{'noise': <0.10000000000000001>}>}>]>}, 'pipeline_classic_light_background': {'name': <'Classic Light Background'>, 'effects': <[<{'type': <'dual_kawase_blur'>, 'id': <'effect_classic_light_blur'>, 'params': <{'unscaled_radius': <30>, 'brightness': <0.59999999999999998>}>}>, <{'type': <'color'>, 'id': <'effect_classic_light_color'>, 'params': <{'color': <(1.0, 1.0, 1.0, 0.25)>, 'blend_mode': <17>}>}>]>}, 'pipeline_classic_dark_background': {'name': <'Classic Dark Background'>, 'effects': <[<{'type': <'dual_kawase_blur'>, 'id': <'effect_classic_dark_blur'>, 'params': <{'unscaled_radius': <30>, 'brightness': <0.59999999999999998>}>}>, <{'type': <'color'>, 'id': <'effect_classic_dark_color'>, 'params': <{'color': <(0.40000000000000002, 0.40000000000000002, 0.40000000000000002, 0.34999999999999998)>, 'blend_mode': <17>}>}>]>}, 'pipeline_df0f4c56-04e5-471f-ba6c-104fc7bfcff4': {'name': <'Panel'>, 'effects': <[<{'type': <'dual_kawase_blur'>, 'id': <'effect_eb4cbe83-3a78-4b6d-ad5d-055a1d15bcd1'>, 'params': <{'unscaled_radius': <0>, 'brightness': <1>}>}>]>}, 'pipeline_default_light': {'name': <'Default (Light mode)'>, 'effects': <[<{'type': <'dual_kawase_blur'>, 'id': <'effect_default_light_blur'>, 'params': <{'unscaled_radius': <30>, 'brightness': <1>}>}>, <{'type': <'color'>, 'id': <'effect_default_light_color'>, 'params': <{'color': <(1.0, 1.0, 1.0, 0.5)>, 'blend_mode': <3>}>}>]>}}";
    "settings-version" = raw "i" "10";
  };
  "org/gnome/shell/extensions/blur-my-shell/appfolder" = {
    "pipeline" = raw "s" "'pipeline_liquid_glass'";
  };
  "org/gnome/shell/extensions/blur-my-shell/applications" = {
    "blacklist" = raw "as" "[]";
    "blur" = raw "b" "true";
    "blur-menus" = raw "b" "false";
    "blur-on-overview" = raw "b" "false";
    "corner-radius" = raw "i" "25";
    "corner-when-maximized" = raw "b" "false";
    "dynamic-opacity" = raw "b" "false";
    "enable-all" = raw "b" "true";
    "opacity" = raw "i" "255";
    "pipeline" = raw "s" "'pipeline_liquid_glass'";
    "pipeline-auto-mode" = raw "b" "false";
    "pipeline-dark" = raw "s" "'pipeline_default'";
    "pipeline-light" = raw "s" "'pipeline_default_light'";
    "static-blur" = raw "b" "true"; # defaut : false
    "unblur-when-fullscreen" = raw "b" "false";
  };
  "org/gnome/shell/extensions/blur-my-shell/coverflow-alt-tab" = {
    "pipeline" = raw "s" "'pipeline_liquid_glass'";
  };
  "org/gnome/shell/extensions/blur-my-shell/dash-to-dock" = {
    "blur" = raw "b" "true";
    "override-background" = raw "b" "true";
    "pipeline" = raw "s" "'pipeline_liquid_glass'";
    "pipeline-dark" = raw "s" "'pipeline_default'";
    "pipeline-light" = raw "s" "'pipeline_default_light'";
    "static-blur" = raw "b" "true";
    "style-dash-to-dock" = raw "i" "3";
    "unblur-in-overview" = raw "b" "false";
  };
  "org/gnome/shell/extensions/blur-my-shell/lockscreen" = {
    "pipeline" = raw "s" "'pipeline_liquid_glass'";
  };
  "org/gnome/shell/extensions/blur-my-shell/overview" = {
    "blur" = raw "b" "true";
    "pipeline" = raw "s" "'pipeline_default'";
    "workspace-corner-radius" = raw "i" "50";
  };
  "org/gnome/shell/extensions/blur-my-shell/panel" = {
    "blur" = raw "b" "false";
    "corner-radius" = raw "i" "0";
    "force-light-text" = raw "b" "false";
    "match-theme-in-overview" = raw "b" "false";
    "override-background" = raw "b" "true";
    "override-background-dynamically" = raw "b" "false";
    "pipeline" = raw "s" "'pipeline_liquid_glass'";
    "pipeline-dark" = raw "s" "'pipeline_default'";
    "pipeline-light" = raw "s" "'pipeline_default_light'";
    "rounded-corners" = raw "i" "1";
    "static-blur" = raw "b" "true";
    "unblur-in-overview" = raw "b" "false";
  };
  "org/gnome/shell/extensions/blur-my-shell/popup" = {
    "static-blur" = raw "b" "true";
    "pipeline" = raw "s" "'pipeline_liquid_glass'";
    "screenshot-corner-radius" = raw "i" "36";
  };
  "org/gnome/shell/extensions/blur-my-shell/screenshot" = {
    "pipeline" = raw "s" "'pipeline_liquid_glass'";
  };
  "org/gnome/shell/extensions/blur-my-shell/window-list" = {
    "pipeline" = raw "s" "'pipeline_liquid_glass'";
  };
  "org/gnome/shell/extensions/dash2dock-lite" = {
    "animation-bounce-frequency" = raw "i" "0";
    "animation-bounce-height" = raw "d" "0.75";
    "animation-fps" = raw "i" "0";
    "animation-magnify" = raw "d" "0.40000000000000002";
    "animation-rise" = raw "d" "0.40000000000000002";
    "animation-rise-curve" = raw "i" "1";
    "animation-spread" = raw "d" "0.40000000000000002";
    "apps-icon" = raw "b" "true";
    "apps-icon-front" = raw "b" "true";
    "autohide-dash" = raw "b" "true";
    "autohide-dodge" = raw "b" "true";
    "autohide-speed" = raw "d" "0.5";
    "blur-background" = raw "b" "true";
    "border-color" = raw "(dddd)" "(1.0, 1.0, 1.0, 0.37666666507720947)";
    "border-radius" = raw "d" "2.3251231527093594";
    "border-thickness" = raw "i" "1";
    "customize-label" = raw "b" "true";
    "dock-padding" = raw "d" "1.0";
    "downloads-icon" = raw "b" "false";
    "edge-distance" = raw "d" "0.63636363636363646";
    "icon-border-radius" = raw "d" "3.0";
    "icon-resolution" = raw "i" "2";
    "icon-size" = raw "d" "0.07575757575757576";
    "icon-spacing" = raw "d" "0.0";
    "items-pullout-angle" = raw "d" "0.5";
    "label-border-color" = raw "(dddd)" "(1.0, 1.0, 1.0, 0.49333333969116211)";
    "label-border-radius" = raw "d" "6.0";
    "label-border-thickness" = raw "i" "1";
    "lamp-app-animation" = raw "b" "true";
    "msg-to-ext" = raw "s" "''";
    "open-app-animation" = raw "b" "true";
    "panel-mode" = raw "b" "false";
    "preferred-monitor" = raw "i" "0";
    "pressure-sense" = raw "b" "false";
    "pressure-sense-sensitivity" = raw "d" "0.33000000000000002";
    "running-indicator-style" = raw "i" "1";
    "scroll-sensitivity" = raw "d" "0.33000000000000002";
    "separator-thickness" = raw "i" "1";
    "shrink-icons" = raw "b" "false";
    "trash-icon" = raw "b" "true";
  };
  "org/gnome/shell/extensions/global-menu" = {
    "blur-popups" = raw "b" "false";
    "bold-app-name" = raw "b" "true";
    "enable-fallback-menu" = raw "b" "true";
    "hide-app-name" = raw "b" "false";
    "hide-workspace-indicator" = raw "b" "true";
  };
  "org/gnome/shell/extensions/globalmenu" = {
    "desktop-app-name" = raw "s" "'Finder'";
    "menu-help-enabled" = raw "b" "false";
    "show-indicator" = raw "b" "false";
    "show-logo-menu" = raw "b" "true";
  };
  "org/gnome/shell/extensions/just-perfection" = {
    "accent-color-icon" = raw "b" "false";
    "activities-button" = raw "b" "false";
    "clock-menu-position" = raw "i" "1";
    "clock-menu-position-offset" = raw "i" "9";
    "controls-manager-spacing-size" = raw "i" "0";
    "invert-calendar-column-items" = raw "b" "false";
    "keyboard-layout" = raw "b" "true";
    "panel-button-padding-size" = raw "i" "1";
    "panel-icon-size" = raw "i" "0";
    "panel-indicator-padding-size" = raw "i" "4";
    "panel-size" = raw "i" "0";
    "workspace-background-corner-size" = raw "i" "0";
  };
  "org/gnome/shell/extensions/liquidglass-widgets" = {
    "appearance" = raw "i" "0";
    "blur-radius-px" = raw "i" "3";
    "calendar-enabled" = raw "b" "true";
    "calendar-layout" = raw "i" "0";
    "calendar-size" = raw "i" "140";
    "calendar-x" = raw "i" "164";
    "calendar-y" = raw "i" "46";
    "chroma-strength-pct" = raw "i" "100";
    "city-1-enabled" = raw "b" "false";
    "city-2-enabled" = raw "b" "false";
    "city-3-enabled" = raw "b" "false";
    "city-digital-enabled" = raw "b" "false";
    "clock-analog-2-enabled" = raw "b" "false";
    "clock-analog-3-enabled" = raw "b" "false";
    "clock-analog-3-size" = raw "i" "140";
    "clock-analog-3-x" = raw "i" "12";
    "clock-analog-3-y" = raw "i" "46";
    "clock-analog-enabled" = raw "b" "false";
    "clock-analog-opaque-background" = raw "b" "true";
    "clock-analog-size" = raw "i" "140";
    "clock-analog-smooth-seconds" = raw "b" "true";
    "clock-analog-x" = raw "i" "10";
    "clock-analog-y" = raw "i" "45";
    "clock-digital-enabled" = raw "b" "true";
    "clock-digital-size" = raw "i" "140";
    "clock-digital-smooth-seconds" = raw "b" "true";
    "clock-digital-x" = raw "i" "15";
    "clock-digital-y" = raw "i" "46";
    "clock-glass-text-enabled" = raw "b" "true";
    "clock-glass-text-glyph-font" = raw "i" "0";
    "clock-glass-text-size" = raw "i" "200";
    "clock-glass-text-text-tint-pct" = raw "i" "5";
    "clock-glass-text-x" = raw "i" "526";
    "clock-glass-text-y" = raw "i" "88";
    "corner-radius" = raw "i" "56";
    "lock-position" = raw "b" "false";
    "music-layout" = raw "i" "1";
    "music-size" = raw "i" "140";
    "music-x" = raw "i" "14";
    "music-y" = raw "i" "345";
    "refract-ior-x100" = raw "i" "400";
    "refract-scale" = raw "i" "300";
    "refract-thickness" = raw "i" "13";
    "roundness-x10" = raw "i" "59";
    "spec-strength-pct" = raw "i" "100";
    "style-mode" = raw "i" "0";
    "timer-enabled" = raw "b" "true";
    "timer-end-time" = raw "x" "1794757471834";
    "timer-minutes" = raw "i" "15";
    "timer-remaining" = raw "x" "0";
    "timer-seconds" = raw "i" "0";
    "timer-size" = raw "i" "140";
    "timer-state" = raw "i" "0";
    "timer-x" = raw "i" "18";
    "timer-y" = raw "i" "496";
    "tint-alpha-pct" = raw "i" "0";
    "weather-enabled" = raw "b" "true";
    "weather-latitude" = raw "d" "49.919519999999999";
    "weather-location" = raw "s" "'Saint-Michel'";
    "weather-longitude" = raw "d" "4.1327800000000003";
    "weather-size" = raw "i" "140";
    "weather-x" = raw "i" "15";
    "weather-y" = raw "i" "198";
  };
  "org/gnome/shell/extensions/rounded-windows" = {
    "corner-radius" = raw "i" "25";
    "keep-rounded-maximized" = raw "b" "true";
    "skip-libadwaita-app" = raw "b" "false";
    "skip-libhandy-app" = raw "b" "false";
  };
  "org/gnome/shell/extensions/user-theme" = {
    "name" = raw "s" "'WhiteSur-Dark'";
  };
}
