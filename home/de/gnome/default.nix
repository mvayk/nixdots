{theme, ...}: {
  imports = [
    ./${theme}.nix
    ../../wayland.nix
  ];
}
