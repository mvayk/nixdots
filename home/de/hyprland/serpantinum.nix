{pkgs, ...}: {
  imports = [../../themes/serpantinum/default.nix];
  wayland.windowManager.hyprland.configType = "lua";

  xdg.configFile."hypr/hyprland.lua".text = ''
    hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
    hl.env("QSG_RENDER_LOOP", "threaded")

    hl.config({
      general = {
        gaps_in = 0,
        gaps_out = 0,
        border_size = 0,
        col = {
          active_border = "rgba(ffffff66)",
          inactive_border = "rgba(ffffff22)",
        },
      },

      misc = {
        background_color = "0x000000",
      },

      decoration = {
        rounding = 0,

        shadow = {
          enabled = true,
          range = 20,
          render_power = 3,
          offset = "0 0",
          color = "rgba(00000050)",
        },

        blur = {
          enabled = false,
          size = 2,
          passes = 1,
          noise = 0.0,
          brightness = 1.0,
          contrast = 1.0,
        },
      },

      animations = {
        enabled = false,
      },

      group = {
        groupbar = {
          enabled = true,
          height = 16,
          font_family = "JetBrainsMono",
          font_size = 8,
          font_weight_active = "bold",
          font_weight_inactive = "bold",
          text_color = "rgba(ffffffff)",
          col = {
            active = "rgba(000000ff)",
            inactive = "rgba(000000ff)",
          },
        },
      },
    })

    hl.bind("Pause",              hl.dsp.exec_cmd("serpantinum volume mic-toggle"))
    hl.bind("Print",              hl.dsp.exec_cmd("serpantinum screenshot"))
    hl.bind("SUPER + O",          hl.dsp.exec_cmd("serpantinum lock"))
    hl.bind("SUPER + A",          hl.dsp.exec_cmd("serpantinum msg toggle launcher"))
    hl.bind("SUPER + Page_Up",    hl.dsp.exec_cmd("serpantinum volume raise"))
    hl.bind("SUPER + Page_Down",  hl.dsp.exec_cmd("serpantinum volume lower"))
    hl.bind("SUPER + CTRL + W",   hl.dsp.exec_cmd("serpantinum msg toggle wallpaper"))

    hl.on("hyprland.start", function()
      hl.exec_cmd("serpantinumd start")
    end)
  '';
}
