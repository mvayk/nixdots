{
  pkgs,
  config,
  lib,
  inputs,
  mkSub,
  ...
}: let
  # macOS 26 "Liquid Glass" assets from xnoviiq/MacOS-26-Gnome:
  # MacTahoe-Dark-alt GTK theme, WhiteSur-Dark shell theme, MacOS-Like-Dark
  # icons, SF Pro fonts, the Liquid Glass GTK stylesheets and the custom
  # desktop widgets extension.
  macos26 = pkgs.callPackage ../../../modules/nixpkgs/macos-26-gnome/package.nix {};

  # Provides MacTahoe-blue-light (inherited by MacOS-Like-Dark) and the
  # MacTahoe-dark cursor theme.
  mactahoe-icon-theme = pkgs.callPackage ../../../modules/nixpkgs/mactahoe-icon-theme/package.nix {};

  # Older MacTahoe build kept for its light and blue/purple accent variants.
  # The Liquid Glass theme above remains the active one.
  mactahoe-gtk-theme = pkgs.callPackage ../../../modules/nixpkgs/mactahoe-gtk-theme/package.nix {};

  # GNOME Shell extensions used by the MacOS-26-Gnome setup.
  extensions = with pkgs.gnomeExtensions; [
    blur-my-shell
    dash2dock-lite
    spotlight
    just-perfection
    appindicator
    global-menu
    global-menu-for-gnome
    rounded-window-corners
    compiz-alike-magic-lamp-effect
    disable-unredirect
    user-themes
  ];

  # Extension settings generated from MacOS-26-Gnome's dconf dump. Kept in a
  # separate data file so this module stays readable.
  macos26Dconf = import ../../../modules/nixpkgs/macos-26-gnome/dconf.nix;
in {
  imports = [../../features/ghostty.nix];

  programs.ghostty = {
    settings = {
      background-opacity = 0.9;
      shell-integration = ["zsh"];
      font-family = "Annotation Mono";
      cursor-style = "block";
      shell-integration-features = ["no-cursor"];
      theme = "Oxocarbon";
    };
  };

  xdg.configFile."ghostty/shaders/cursor_tail.glsl".source = ../../features/ghostty/cursor_tail.glsl;

  gtk = {
    enable = true;
    gtk4.theme = null;
    theme = {
      name = "MacTahoe-Dark-alt";
      package = macos26;
    };
    iconTheme = {
      name = "MacOS-Like-Dark";
      package = macos26;
    };
    gtk3.extraConfig.gtk-application-prefer-dark-theme = true;
  };

  # macOS Tahoe pointer cursor.
  home.pointerCursor = {
    enable = true;
    name = "MacTahoe-dark";
    package = mactahoe-icon-theme;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  # The User Themes extension reads shell themes from the user theme
  # directory, so both themes are linked there explicitly.
  home.file.".local/share/themes/MacTahoe-Dark-alt".source = "${macos26}/share/themes/MacTahoe-Dark-alt";
  home.file.".local/share/themes/WhiteSur-Dark".source = "${macos26}/share/themes/WhiteSur-Dark";

  # Liquid Glass GTK-4.0 (libadwaita) user stylesheet.
  home.file.".config/gtk-4.0/gtk.css".source = "${macos26}/share/macos-26-gnome/gtk-4.0/gtk.css";
  home.file.".config/gtk-4.0/gtk-dark.css".source = "${macos26}/share/macos-26-gnome/gtk-4.0/gtk-dark.css";
  home.file.".config/gtk-4.0/gtk-Dark.css".source = "${macos26}/share/macos-26-gnome/gtk-4.0/gtk-Dark.css";
  home.file.".config/gtk-4.0/gtk-Light.css".source = "${macos26}/share/macos-26-gnome/gtk-4.0/gtk-Light.css";
  home.file.".config/gtk-4.0/assets".source = "${macos26}/share/macos-26-gnome/gtk-4.0/assets";
  home.file.".config/gtk-4.0/windows-assets".source = "${macos26}/share/macos-26-gnome/gtk-4.0/windows-assets";

  home.packages = with pkgs;
    [
      gnome-tweaks
      gnome-calendar
      gnome-weather
    ]
    ++ extensions
    ++ [
      macos26
      mactahoe-icon-theme
      mactahoe-gtk-theme
    ];

  # Let Qt applications follow the GTK theme.
  qt = {
    enable = true;
    platformTheme.name = "gtk3";
  };

  home.sessionVariables = {};

  dconf.settings =
    macos26Dconf
    // {
      "org/gnome/desktop/interface" = {
        color-scheme = "prefer-dark";
        accent-color = "pink";
        font-name = "SF Pro Display 11";
        document-font-name = "SF Pro Display 11";
        monospace-font-name = "JetBrainsMono Nerd Font Mono 10";
        gtk-theme = "MacTahoe-Dark-alt";
        icon-theme = "MacOS-Like-Dark";
        cursor-theme = "MacTahoe-dark";
        cursor-size = 24;
        enable-animations = true;
      };
      "org/gnome/desktop/wm/preferences" = {
        # macOS-style: traffic lights on the left.
        button-layout = "close,minimize,maximize:";
        num-workspaces = 4;
        focus-mode = "sloppy";
        auto-raise = false;
        titlebar-font = "SF Pro Display Bold 11";
      };
      "org/gnome/shell" = {
        disable-user-extensions = false;
        disable-extension-version-validation = true;
        enabled-extensions =
          map (extension: extension.extensionUuid) extensions
          ++ ["liquidglass-widgets@local"];
        disabled-extensions = [
          "dash-to-dock@micxgx.gmail.com"
          "ubuntu-dock@ubuntu.com"
          "tiling-assistant@ubuntu.com"
          "cupertino-dock-lite@rinzler69-wastaken.github.com"
          "macos-dock@vinnytherobot.github.io"
          "rounded-window-corners@fxgn"
          "org.waywallen.gnome@waywallen.io"
          "fildemGMenu@gonza.com"
          "logomenu@aryan_k"
          "ding@rastersoft.com"
          "liquid-glass@thinkingcoding1231.gmail.com"
        ];
      };
    };
}
