{
  pkgs,
  lib,
  config,
  mkSub,
  ...
}: let
  cfg = config.my.fonts;
in {
  options.my.fonts = {
    enable = lib.mkEnableOption "desktop fonts";
    core.enable = mkSub cfg.enable "fonts used by themes and terminal configs";
    nerd.enable = mkSub false "additional Nerd Font families";
    cjk.enable = mkSub false "CJK fonts";
    extra.enable = mkSub false "additional utility font families";
  };

  config = lib.mkMerge [
    (lib.mkIf cfg.enable {
      fonts.enableDefaultPackages = false;
    })

    (lib.mkIf cfg.core.enable {
      fonts.packages = with pkgs; [
        annotation-mono
        nerd-fonts.jetbrains-mono
        nerd-fonts.agave
        nerd-fonts.proggy-clean-tt
        nerd-fonts.symbols-only
        noto-fonts
        noto-fonts-color-emoji
        noto-fonts-monochrome-emoji
      ];
    })

    (lib.mkIf cfg.nerd.enable {
      fonts.packages = with pkgs; [
        nerd-fonts.iosevka
        nerd-fonts.victor-mono
        nerd-fonts.daddy-time-mono
        nerd-fonts.mononoki
        nerd-fonts.space-mono
        nerd-fonts.inconsolata
        nerd-fonts._3270
        nerd-fonts.terminess-ttf
        nerd-fonts.bigblue-terminal
        nerd-fonts.comic-shanns-mono
        nerd-fonts.intone-mono
        nerd-fonts.martian-mono
        nerd-fonts."m+"
        nerd-fonts.atkynson-mono
        nerd-fonts.tinos
        nerd-fonts.open-dyslexic
        nerd-fonts.droid-sans-mono
      ];
    })

    (lib.mkIf cfg.cjk.enable {
      fonts.packages = with pkgs; [
        noto-fonts-cjk-sans
      ];
    })

    (lib.mkIf cfg.extra.enable {
      fonts.packages = with pkgs; [
        liberation_ttf
        dejavu_fonts
        font-awesome
        unifont
        fixedsys-excelsior
        maple-mono.NF
      ];
    })
  ];
}
