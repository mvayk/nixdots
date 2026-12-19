{
  lib,
  machine,
  theme,
  ...
}: {
  imports = [
    ./${theme}.nix
    ../../wayland.nix
  ];

  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
  };

  xdg.configFile."hypr/hyprland.lua".text = ''
    local mod = "SUPER"

    hl.env("XDG_CURRENT_DESKTOP", "Hyprland")

    hl.config({
      input = {
        kb_layout = "us",
        kb_options = "caps:escape_shifted_capslock",
        accel_profile = "flat",
        force_no_accel = 1,
        follow_mouse = 1,
        sensitivity = 1,
        touchpad = {
          natural_scroll = false,
          scroll_factor = 0.25,
        },
      },

      dwindle = {
        preserve_split = true,
      },

      misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
      },
    })

    hl.window_rule({
      match = { class = "^(osu!)$" },
      immediate = true,
    })

    ${
      if machine == "flandre"
      then ''
        hl.monitor({ output = "DP-2", mode = "2560x1440@240", position = "0x720",    scale = 1 })
        hl.monitor({ output = "DP-1", mode = "2560x1440@240", position = "2560x720", scale = 1 })
        hl.monitor({ output = "DP-3", mode = "2560x1440@240", position = "5120x0",   scale = 1, transform = 3 })
      ''
      else ''
        hl.monitor({ output = "eDP-1", mode = "1920x1080@144", position = "0x0", scale = 1 })
      ''
    }

    hl.bind(mod .. " + M", hl.dsp.exit())
    hl.bind(mod .. " + E", hl.dsp.exec_cmd("dolphin"))
    hl.bind(mod .. " + T", hl.dsp.exec_cmd("ghostty"))
    hl.bind(mod .. " + W", hl.dsp.exec_cmd("firefox"))
    hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }))
    hl.bind(mod .. " + P", hl.dsp.window.pseudo())
    hl.bind(mod .. " + N", hl.dsp.layout("swapsplit"))
    hl.bind(mod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
    hl.bind(mod .. " + Q", hl.dsp.window.close())

    hl.bind("End", hl.dsp.exec_cmd([[grim -g "$(slurp)" - | tee ~/Documents/sync/pictures/screenshots/$(date +%Y-%m-%d_%H-%M-%S).png | wl-copy]]))

    local dirs = { H = "left", L = "right", K = "up", J = "down" }
    for key, dir in pairs(dirs) do
      hl.bind(mod .. " + " .. key, hl.dsp.focus({ direction = dir }))
      hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = dir }))
    end

    hl.bind(mod .. " + ALT + L", hl.dsp.window.resize({ x = 10,  y = 0,   relative = true }))
    hl.bind(mod .. " + ALT + H", hl.dsp.window.resize({ x = -10, y = 0,   relative = true }))
    hl.bind(mod .. " + ALT + K", hl.dsp.window.resize({ x = 0,   y = -10, relative = true }))
    hl.bind(mod .. " + ALT + J", hl.dsp.window.resize({ x = 0,   y = 10,  relative = true }))

    for i = 1, 10 do
      local key = tostring(i % 10)
      hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
      hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
    end

    hl.bind(mod .. " + S", hl.dsp.workspace.toggle_special("magic"))
    hl.bind(mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

    hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
    hl.bind(mod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

    hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
    hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

    ${lib.optionalString (machine == "coerxion") ''
      hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("pamixer --increase 5"))
      hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("pamixer --decrease 5"))
      hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl set 1%+"))
      hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 1%-"))

      hl.bind("switch:Lid Switch", hl.dsp.exec_cmd("hyprlock && systemctl suspend"), { locked = true })
    ''}
  '';
}
