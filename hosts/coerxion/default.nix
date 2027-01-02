{
  config,
  pkgs,
  ...
}: {
  imports = [
    ./hardware.nix
    ../../modules/core.nix
    ../../modules/profiles/default.nix
    ../../modules/features/gdm.nix
  ];

  boot = {
    loader.limine = {
      resolution = "1920x1080";
      style = {
        wallpapers = [../../modules/styling/wallpaper.png];
        wallpaperStyle = "centered";
        backdrop = "000000";
        interface.resolution = "1920x1080";
      };
    };
  };

  my.desktop.enable = true;
  my.network.enable = true;
  my.media.enable = true;
  my.dev.enable = true;
  my.ai.enable = false;
  my.ai.dev.enable = true;
  my.dev.editors.terminal.enable = true;
  my.dev.emacs.enable = false;
  my.gaming.steam.enable = true;
  my.cli.enable = true;

  networking.hostName = "coerxion";
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };

  boot.initrd.availableKernelModules = ["i915"];

  hardware = {
    opentabletdriver = {
      enable = true;
      daemon.enable = true;
    };
  };

  services = {
    logrotate.checkConfig = false;
    xserver.videoDrivers = [
      "modesetting"
      "nvidia"
      "intel"
    ];
  };

  environment.sessionVariables = {
    __NV_PRIME_RENDER_OFFLOAD = "1";
    __NV_PRIME_RENDER_OFFLOAD_PROVIDER = "NVIDIA-G0";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    __VK_LAYER_NV_optimus = "NVIDIA_only";
  };

  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };

    nvidia = {
      modesetting.enable = true;
      package = config.boot.kernelPackages.nvidiaPackages.latest;
      open = false;
      nvidiaSettings = true;
      powerManagement.enable = true;
      powerManagement.finegrained = false;

      prime = {
        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
        sync = {
          enable = false;
        };

        intelBusId = "PCI:0:2:0";
        nvidiaBusId = "PCI:1:0:0";
      };
    };
  };

  environment.systemPackages = with pkgs; [
    prismlauncher
  ];
}
