{lib, theme, ...}: {
  imports =
    lib.optionals (theme != "default") [./${theme}.nix]
    ++ [../../wayland.nix];
}
