{
  lib,
  stdenv,
  fetchgit,
  glib,
  gtk3,
}:

# Packages the theming assets from xnoviiq/MacOS-26-Gnome.
#
# Only the pieces relevant to a GNOME desktop are checked out; the Firefox,
# GDM, wallpaper and application-specific parts of the upstream repository are
# intentionally left out. The GNOME Shell extensions used by the project are
# available from nixpkgs, so only the custom Liquid Glass widgets extension is
# shipped here.
stdenv.mkDerivation {
  pname = "macos-26-gnome";
  version = "unstable-2026-11-18";

  src = fetchgit {
    url = "https://github.com/xnoviiq/MacOS-26-Gnome";
    rev = "c3eb105e79d9ea832ffacf188196065ad5c68a8d";
    sparseCheckout = [
      "themes/MacTahoe-Dark-alt"
      "themes/WhiteSur-Dark"
      "icons/MacOS-Like-Dark"
      "fonts"
      "configs/gtk-3.0"
      "configs/gtk-4.0"
      "extensions/liquidglass-widgets@local"
    ];
    hash = "sha256-ur6V/Q1lhDWY6Ludj3hyt3ERd6sI8y+Zp3VHWB5mHXQ=";
  };

  nativeBuildInputs = [
    glib
    gtk3
  ];

  dontBuild = true;

  installPhase = ''
    runHook preInstall

    mkdir -p \
      "$out/share/themes" \
      "$out/share/icons" \
      "$out/share/fonts/opentype/macos-26" \
      "$out/share/macos-26-gnome" \
      "$out/share/gnome-shell/extensions"

    # GTK theme (MacTahoe-Dark-alt, second-generation traffic lights) and the
    # shell theme used by the project (WhiteSur-Dark).
    cp -r themes/MacTahoe-Dark-alt "$out/share/themes/"
    cp -r themes/WhiteSur-Dark "$out/share/themes/"

    # macOS-style squircle icon theme. It inherits MacTahoe-blue-light, which is
    # provided by the separately packaged MacTahoe icon theme.
    cp -r icons/MacOS-Like-Dark "$out/share/icons/"

    # The upstream icon theme contains one dangling symlink; drop it so the
    # fixup phase does not reject the output.
    find "$out/share/icons/MacOS-Like-Dark" -xtype l -delete
    gtk-update-icon-cache -f -t "$out/share/icons/MacOS-Like-Dark"

    # SF Pro Display and the widget fonts. The emoji file upstream is empty.
    find fonts -type f -size +0c \( -name '*.otf' -o -name '*.ttf' \) \
      -exec cp {} "$out/share/fonts/opentype/macos-26/" \;

    # Liquid Glass GTK-3.0 / GTK-4.0 user stylesheets and their assets.
    cp -r configs/gtk-3.0 "$out/share/macos-26-gnome/gtk-3.0"
    cp -r configs/gtk-4.0 "$out/share/macos-26-gnome/gtk-4.0"

    # Custom desktop widgets extension (not in nixpkgs).
    cp -r "extensions/liquidglass-widgets@local" "$out/share/gnome-shell/extensions/"
    glib-compile-schemas \
      "$out/share/gnome-shell/extensions/liquidglass-widgets@local/schemas"

    runHook postInstall
  '';

  meta = {
    description = "macOS 26 Liquid Glass theme assets for GNOME";
    homepage = "https://github.com/xnoviiq/MacOS-26-Gnome";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
  };
}
