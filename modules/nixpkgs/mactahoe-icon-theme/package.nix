{ stdenv, lib, fetchFromGitHub, gtk3 }:

let
  icon-src = fetchFromGitHub {
    owner = "vinceliuice";
    repo = "MacTahoe-icon-theme";
    rev = "main";
    sha256 = "sha256-NAahlBOYub0QlqkYStamoCbyWh+H5JG/iFm4Ws9EU3A=";
  };
in
stdenv.mkDerivation {
  pname = "mactahoe-icon-theme";
  version = "unstable";

  src = icon-src;

  nativeBuildInputs = [ gtk3 ];

  buildPhase = ''
    runHook preBuild

    REPO_ROOT="$PWD"
    SRC_ROOT="$REPO_ROOT/src"
    THEME_NAME="MacTahoe"

    if [ ! -f "$SRC_ROOT/index.theme" ]; then
      echo "ERROR: could not locate MacTahoe icon source under $SRC_ROOT"
      ls -la "$REPO_ROOT"
      exit 1
    fi

    # Faithful port of install() from install.sh.
    install_theme() {
      local theme="$1"   # accent suffix, e.g. empty or -blue
      local color="$2"   # empty | -light | -dark
      local theme_dir="build/$THEME_NAME$theme$color"

      echo "Installing $theme_dir..."

      rm -rf "$theme_dir"
      mkdir -p "$theme_dir"

      cp -r "$REPO_ROOT/COPYING" "$REPO_ROOT/AUTHORS" "$theme_dir"
      cp -r "$SRC_ROOT/index.theme" "$theme_dir"
      sed -i "s/$THEME_NAME/$THEME_NAME$theme$color/g" "$theme_dir/index.theme"

      # ----------------------------- base -----------------------------
      if [ "$color" = "" ]; then
        mkdir -p "$theme_dir/status"
        cp -r "$SRC_ROOT"/{actions,animations,apps,categories,devices,emotes,emblems,mimes,places,preferences} "$theme_dir"
        cp -r "$SRC_ROOT"/status/{16,22,24,32,symbolic} "$theme_dir/status"

        if [ "$theme" != "" ]; then
          cp -r "$REPO_ROOT/colors/color$theme"/*.svg "$theme_dir/places/scalable"
        fi

        # The dark trash icons are only used by the -dark variant.
        rm -f "$theme_dir/places/scalable/user-trash-dark.svg" \
              "$theme_dir/places/scalable/user-trash-full-dark.svg"

        # Alias symlinks (this is what makes apps actually find the icons).
        cp -r "$REPO_ROOT"/links/{actions,apps,categories,devices,emotes,emblems,mimes,places,status,preferences} "$theme_dir"
      fi

      # ----------------------------- light ----------------------------
      if [ "$color" = "-light" ]; then
        mkdir -p "$theme_dir/status"
        cp -r "$SRC_ROOT"/status/{16,22,24,32} "$theme_dir/status"
        sed -i "s/#f2f2f2/#363636/g" "$theme_dir"/status/{16,22,24,32}/*
        cp -r "$REPO_ROOT"/links/status/{16,22,24,32} "$theme_dir/status"

        (
          cd build
          base="$THEME_NAME$theme"
          ldir="$THEME_NAME$theme-light"
          for d in actions animations apps categories devices emotes emblems mimes places preferences; do
            ln -s "../$base/$d" "$ldir/$d"
          done
          ln -s "../../$base/status/symbolic" "$ldir/status/symbolic"
        )
      fi

      # ----------------------------- dark -----------------------------
      if [ "$color" = "-dark" ]; then
        mkdir -p "$theme_dir"/{apps,categories,emblems,devices,mimes,places,status}

        cp -r "$SRC_ROOT"/actions "$theme_dir"
        cp -r "$SRC_ROOT"/apps/{16,22,32,symbolic} "$theme_dir/apps"
        cp -r "$SRC_ROOT"/categories/{22,symbolic} "$theme_dir/categories"
        cp -r "$SRC_ROOT"/emblems/symbolic "$theme_dir/emblems"
        cp -r "$SRC_ROOT"/mimes/symbolic "$theme_dir/mimes"
        cp -r "$SRC_ROOT"/devices/{16,22,24,32,symbolic} "$theme_dir/devices"
        cp -r "$SRC_ROOT"/places/{16,22,24,scalable,symbolic} "$theme_dir/places"
        cp -r "$SRC_ROOT"/status/symbolic "$theme_dir/status"

        if [ "$theme" != "" ]; then
          cp -r "$REPO_ROOT/colors/color$theme"/*.svg "$theme_dir/places/scalable"
        fi

        mv -f "$theme_dir/places/scalable/user-trash-dark.svg" "$theme_dir/places/scalable/user-trash.svg"
        mv -f "$theme_dir/places/scalable/user-trash-full-dark.svg" "$theme_dir/places/scalable/user-trash-full.svg"

        # Recolor the fixed-size status/app/action icons for dark backgrounds.
        sed -i "s/#363636/#dedede/g" "$theme_dir"/{actions,devices,places}/{16,22,24}/*.svg
        sed -i "s/#363636/#dedede/g" "$theme_dir"/apps/{16,22,32}/*.svg
        sed -i "s/#363636/#dedede/g" "$theme_dir"/categories/22/*.svg
        sed -i "s/#363636/#dedede/g" "$theme_dir"/{actions,devices}/32/*.svg
        sed -i "s/#363636/#dedede/g" "$theme_dir"/{actions,apps,categories,emblems,devices,mimes,places,status}/symbolic/*.svg

        cp -r "$REPO_ROOT"/links/actions/{16,22,24,32,symbolic} "$theme_dir/actions"
        cp -r "$REPO_ROOT"/links/devices/{16,22,24,32,symbolic} "$theme_dir/devices"
        cp -r "$REPO_ROOT"/links/places/{16,22,24,scalable,symbolic} "$theme_dir/places"
        cp -r "$REPO_ROOT"/links/apps/{16,22,32,symbolic} "$theme_dir/apps"
        cp -r "$REPO_ROOT"/links/categories/{22,symbolic} "$theme_dir/categories"
        cp -r "$REPO_ROOT"/links/mimes/symbolic "$theme_dir/mimes"
        cp -r "$REPO_ROOT"/links/status/symbolic "$theme_dir/status"

        (
          cd build
          base="$THEME_NAME$theme"
          ddir="$THEME_NAME$theme-dark"
          ln -s "../$base/animations" "$ddir/animations"
          ln -s "../$base/emotes" "$ddir/emotes"
          ln -s "../$base/preferences" "$ddir/preferences"
          ln -s "../../$base/categories/32" "$ddir/categories/32"
          ln -s "../../$base/emblems/16" "$ddir/emblems/16"
          ln -s "../../$base/emblems/22" "$ddir/emblems/22"
          ln -s "../../$base/emblems/24" "$ddir/emblems/24"
          ln -s "../../$base/mimes/16" "$ddir/mimes/16"
          ln -s "../../$base/mimes/22" "$ddir/mimes/22"
          ln -s "../../$base/mimes/scalable" "$ddir/mimes/scalable"
          ln -s "../../$base/apps/scalable" "$ddir/apps/scalable"
          ln -s "../../$base/devices/scalable" "$ddir/devices/scalable"
          ln -s "../../$base/status/16" "$ddir/status/16"
          ln -s "../../$base/status/22" "$ddir/status/22"
          ln -s "../../$base/status/24" "$ddir/status/24"
          ln -s "../../$base/status/32" "$ddir/status/32"
        )
      fi

      # index.theme declares ScaledDirectories, so @2x must exist.
      (
        cd "$theme_dir"
        for d in actions animations apps categories devices emotes emblems mimes places preferences status; do
          ln -sf "$d" "$d@2x"
        done
      )

      # Merge the matching Xcursor theme into the base/light/dark dirs.
      # (install.sh installs cursors into the same MacTahoe* directories.)
      if [ "$theme" = "" ]; then
        case "$color" in
          "")        cp -r "$REPO_ROOT/cursors/dist/cursors" "$theme_dir/" ;;
          "-light")  cp -r "$REPO_ROOT/cursors/dist/cursors" "$theme_dir/" ;;
          "-dark")   cp -r "$REPO_ROOT/cursors/dist-dark/cursors" "$theme_dir/" ;;
        esac
      fi

      gtk-update-icon-cache -q "$theme_dir" || true
    }

    for accent in "" "-blue" "-purple"; do
      for color in "" "-light" "-dark"; do
        install_theme "$accent" "$color"
      done
    done

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/icons
    for theme_dir in build/*/; do
      cp -r "$theme_dir" $out/share/icons/
    done

    runHook postInstall
  '';

  meta = with lib; {
    description = "macOS Tahoe like icon theme for Linux";
    homepage = "https://github.com/vinceliuice/MacTahoe-icon-theme";
    license = licenses.gpl3;
    platforms = platforms.linux;
  };
}
