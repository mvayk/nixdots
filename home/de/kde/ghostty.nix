{lib, ...}: {
  imports = [../../features/ghostty.nix];
  programs.ghostty = {
    settings = {
      cursor-style = lib.mkForce "block";
      shell-integration-features = lib.mkForce ["ssh-env,ssh-terminfo,no-cursor"];
      theme = lib.mkForce "IR Black";
      font-family = lib.mkForce "DroidSansM Nerd Font Mono";
      font-style = "Regular";
    };
  };
}
