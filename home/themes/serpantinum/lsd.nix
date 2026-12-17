{config, ...}: {
  programs.lsd = {
    settings.color = {
      when = "always";
      theme = "custom";
    };
  };
  xdg.configFile."lsd/colors.yaml".source =
    config.lib.file.mkOutOfStoreSymlink
    "${config.xdg.configHome}/lsd/serpantinum.yaml";
}
