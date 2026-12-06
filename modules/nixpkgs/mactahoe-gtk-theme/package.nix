{
  stdenv,
  sassc,
  lib,
  fetchFromGitHub,
  # Major GNOME Shell version. Used to pick the right shell widgets
  # (Quick Settings changed in 47/48) and the right libadwaita style.
  gnomeShellVersion ? "51",
}:

let
  theme-src = fetchFromGitHub {
    owner = "vinceliuice";
    repo = "MacTahoe-gtk-theme";
    rev = "main";
    sha256 = "sha256-6a42HU49N4ChSm4AyW7i6FYAIENZzDogpZzM51muCbg=";
  };

  # Mirror the version mapping in libs/lib-core.sh. Upstream caps the
  # widget styles at 48-0, which is what GNOME Shell 48+ (incl. 51) uses.
  gnomeVersion =
    if lib.versionAtLeast gnomeShellVersion "48" then "48-0"
    else if lib.versionAtLeast gnomeShellVersion "47" then "47-0"
    else if lib.versionAtLeast gnomeShellVersion "46" then "46-0"
    else if lib.versionAtLeast gnomeShellVersion "44" then "44-0"
    else if lib.versionAtLeast gnomeShellVersion "42" then "42-0"
    else if lib.versionAtLeast gnomeShellVersion "40" then "40-0"
    else "3-28";

  extensionsVersion =
    if lib.versionAtLeast gnomeShellVersion "46" then "46-0"
    else if lib.versionAtLeast gnomeShellVersion "40" then "40-0"
    else "3-28";

  shellMajor = lib.versions.major gnomeShellVersion;

  # name / colour / accent / blur
  variants = [
    { name = "MacTahoe-Dark";        color = "Dark";  accent = "default"; blur = "false"; }
    { name = "MacTahoe-Light";       color = "Light"; accent = "default"; blur = "false"; }
    { name = "MacTahoe-Dark-Blue";   color = "Dark";  accent = "blue";    blur = "false"; }
    { name = "MacTahoe-Dark-Purple"; color = "Dark";  accent = "purple";  blur = "false"; }
    { name = "MacTahoe-Dark-Blur";   color = "Dark";  accent = "default"; blur = "true";  }
    { name = "MacTahoe-Light-Blur";  color = "Light"; accent = "default"; blur = "true";  }
  ];

  variantCalls = lib.concatMapStringsSep "\n" (v:
    ''build_variant "${v.name}" "${v.color}" "${v.accent}" "${v.blur}"''
  ) variants;
in
stdenv.mkDerivation {
  pname = "mactahoe-gtk-theme";
  version = "unstable";

  src = theme-src;

  nativeBuildInputs = [ sassc ];

  buildPhase = ''
    runHook preBuild

    # Nix store is read-only; work on a writable copy.
    cp -r ${theme-src} build-src
    chmod -R u+w build-src

    SOURCE_ROOT=build-src/src
    if [ ! -f "$SOURCE_ROOT/sass/_gtk-base.scss" ]; then
      echo "ERROR: could not locate MacTahoe source under $SOURCE_ROOT"
      ls -la build-src
      exit 1
    fi

    # Replicates gtk_base()/shell_base()/customize_theme() from
    # libs/lib-install.sh. The theme reads its options from these
    # "-temp" files while compiling.
    prepare_sass() {
      local accent=$1
      local blur=$2

      cp "$SOURCE_ROOT/sass/_gtk-base.scss" "$SOURCE_ROOT/sass/_gtk-base-temp.scss"
      cp "$SOURCE_ROOT/sass/_theme-options.scss" "$SOURCE_ROOT/sass/_theme-options-temp.scss"
      cp "$SOURCE_ROOT/main/gnome-shell/_shell-base.scss" "$SOURCE_ROOT/main/gnome-shell/_shell-base-temp.scss"

      # GNOME 47+ uses the new libadwaita/GTK4 styling.
      sed -i "s/\$gnome_version: 'old'/\$gnome_version: 'new'/" \
        "$SOURCE_ROOT/sass/_gtk-base-temp.scss"

      # Bake the palette into libadwaita's @define-color overrides instead of
      # inheriting Adwaita's default (lighter) window colours.
      sed -i "s/\$accent_type: 'default'/\$accent_type: 'fixed'/" \
        "$SOURCE_ROOT/sass/_gtk-base-temp.scss"

      # Accent colour.
      if [ "$accent" != "default" ]; then
        sed -i "s/\$theme: 'default'/\$theme: '$accent'/" \
          "$SOURCE_ROOT/sass/_gtk-base-temp.scss"
      fi

      # Darker dark colours (upstream --darker).
      sed -i "s/\$darker: 'false'/\$darker: 'true'/" \
        "$SOURCE_ROOT/sass/_theme-options-temp.scss"

      # Blur variant uses the lower secondary opacity.
      if [ "$blur" = "true" ]; then
        sed -i "s/\$blur: 'false'/\$blur: 'true'/" \
          "$SOURCE_ROOT/sass/_theme-options-temp.scss"
      fi

      # GNOME 47+ has the reworked Quick Settings / menu layout.
      sed -i "s/\$shell_version: 'old'/\$shell_version: 'new'/" \
        "$SOURCE_ROOT/sass/_theme-options-temp.scss"

      # Shell widget set / extensions version.
      sed -i "s|\$GNOME_SHELL: 46;|\$GNOME_SHELL: ${shellMajor};|" \
        "$SOURCE_ROOT/main/gnome-shell/_shell-base-temp.scss"
      sed -i "s|widgets-46-0|widgets-${gnomeVersion}|" \
        "$SOURCE_ROOT/main/gnome-shell/_shell-base-temp.scss"
      sed -i "s|extensions-46-0|extensions-${extensionsVersion}|" \
        "$SOURCE_ROOT/main/gnome-shell/_shell-base-temp.scss"
    }

    cleanup_sass() {
      rm -f "$SOURCE_ROOT/sass/_gtk-base-temp.scss" \
            "$SOURCE_ROOT/sass/_theme-options-temp.scss" \
            "$SOURCE_ROOT/main/gnome-shell/_shell-base-temp.scss"
    }

    build_variant() {
      local name=$1
      local color=$2
      local accent=$3
      local blur=$4

      local color_suffix="-$color"
      local accent_suffix=""
      [ "$accent" != "default" ] && accent_suffix="-$accent"

      prepare_sass "$accent" "$blur"

      echo "Building $name..."

      # ------------------- GTK 3.0 -------------------
      mkdir -p "build/$name/gtk-3.0/windows-assets"
      cp -r "$SOURCE_ROOT/assets/gtk/common-assets/assets" "build/$name/gtk-3.0/"
      cp -r "$SOURCE_ROOT/assets/gtk/scalable" "build/$name/gtk-3.0/assets"
      # The CSS references windows-assets/titlebutton-*.png directly, so the
      # *contents* of titlebutton/ must land in windows-assets/ (not a subdir).
      cp -r "$SOURCE_ROOT/assets/gtk/windows-assets/titlebutton/." \
        "build/$name/gtk-3.0/windows-assets/"
      cp "$SOURCE_ROOT/assets/gtk/thumbnails/thumbnail$color_suffix$accent_suffix.png" \
        "build/$name/gtk-3.0/thumbnail.png"
      sassc -t expanded "$SOURCE_ROOT/main/gtk-3.0/gtk$color_suffix.scss" \
        "build/$name/gtk-3.0/gtk.css"
      sassc -t expanded "$SOURCE_ROOT/main/gtk-3.0/gtk-Dark.scss" \
        "build/$name/gtk-3.0/gtk-dark.css"

      # ------------------- GTK 4.0 -------------------
      mkdir -p "build/$name/gtk-4.0/windows-assets"
      cp -r "$SOURCE_ROOT/assets/gtk/common-assets/assets" "build/$name/gtk-4.0/"
      cp -r "$SOURCE_ROOT/assets/gtk/scalable" "build/$name/gtk-4.0/assets"
      cp -r "$SOURCE_ROOT/assets/gtk/windows-assets/titlebutton/." \
        "build/$name/gtk-4.0/windows-assets/"
      cp "$SOURCE_ROOT/assets/gtk/thumbnails/thumbnail$color_suffix$accent_suffix.png" \
        "build/$name/gtk-4.0/thumbnail.png"
      sassc -t expanded "$SOURCE_ROOT/main/gtk-4.0/gtk$color_suffix.scss" \
        "build/$name/gtk-4.0/gtk.css"
      sassc -t expanded "$SOURCE_ROOT/main/gtk-4.0/gtk-Dark.scss" \
        "build/$name/gtk-4.0/gtk-dark.css"

      # ------------------- GNOME Shell -------------------
      mkdir -p "build/$name/gnome-shell/assets"
      cp -r "$SOURCE_ROOT/assets/gnome-shell/icons" "build/$name/gnome-shell/"
      cp "$SOURCE_ROOT/main/gnome-shell/pad-osd.css" "build/$name/gnome-shell/"
      sassc -t expanded "$SOURCE_ROOT/main/gnome-shell/gnome-shell$color_suffix.scss" \
        "build/$name/gnome-shell/gnome-shell.css"
      cp -r "$SOURCE_ROOT/assets/gnome-shell/common-assets/." "build/$name/gnome-shell/assets/"
      cp -r "$SOURCE_ROOT/assets/gnome-shell/assets$color_suffix/." "build/$name/gnome-shell/assets/"
      cp -r "$SOURCE_ROOT/assets/gnome-shell/theme$accent_suffix/." "build/$name/gnome-shell/assets/"
      cp "$SOURCE_ROOT/assets/gnome-shell/activities/activities-apple.svg" \
        "build/$name/gnome-shell/assets/activities.svg"
      cp "$SOURCE_ROOT/assets/gnome-shell/activities/activities-apple.svg" \
        "build/$name/gnome-shell/assets/activities-white.svg"
      (
        cd "build/$name/gnome-shell"
        mv -f assets/no-events.svg no-events.svg 2>/dev/null || true
        mv -f assets/process-working.svg process-working.svg 2>/dev/null || true
        mv -f assets/no-notifications.svg no-notifications.svg 2>/dev/null || true
      )

      # ------------------- index.theme -------------------
      cat > "build/$name/index.theme" <<THEMEEOF
[Desktop Entry]
Type=X-GNOME-Metatheme
Name=$name
Comment=A macOS Tahoe like GTK theme based on Elegant Design
Encoding=UTF-8

[X-GNOME-Metatheme]
GtkTheme=$name
MetacityTheme=$name
IconTheme=MacTahoe-blue
CursorTheme=Bibata-Modern-Classic
ButtonLayout=close,minimize,maximize:menu
THEMEEOF

      cleanup_sass
    }

    ${variantCalls}

    # ------------------- Dash to Dock stylesheet -------------------
    # Mirrors tweaks.sh install_dash_to_dock_theme: compile with gtk_base
    # applied so the dock uses the same colours/transparency as the theme.
    prepare_sass "default" "true"
    mkdir -p dash-to-dock build/other/dash-to-dock
    cp "$SOURCE_ROOT/../other/dash-to-dock/_dash-to-dock-4.scss" \
      build/other/dash-to-dock/
    cp -r "$SOURCE_ROOT/sass" build/sass
    cat > build/other/dash-to-dock/stylesheet-4.scss <<'D2DEOF'
$variant: 'dark';
$laptop: 'false';
$trans: 'true';
$black: 'false';
$theme: 'default';

@import '../../sass/variables';
@import '../../sass/colors';
@import '_dash-to-dock-4.scss';
D2DEOF
    sassc -t expanded build/other/dash-to-dock/stylesheet-4.scss \
      dash-to-dock/stylesheet.css
    cleanup_sass
    rm -rf build/other build/sass

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/themes $out/share/dash-to-dock

    for theme_dir in build/*/; do
      theme_name=$(basename "$theme_dir")
      cp -r "build/$theme_name" "$out/share/themes/"
    done

    cp dash-to-dock/stylesheet.css "$out/share/dash-to-dock/stylesheet.css"

    runHook postInstall
  '';

  meta = with lib; {
    description = "macOS Tahoe like GTK theme for Linux";
    homepage = "https://github.com/vinceliuice/MacTahoe-gtk-theme";
    license = licenses.gpl3;
    platforms = platforms.linux;
  };
}
