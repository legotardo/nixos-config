{
  imports = [
    ./hardware-configuration.nix
    ../common.nix
  ];

  hardware.asahi.enable = true;

  boot.loader = {
    systemd-boot = {
      enable = true;
      configurationLimit = 10;
    };
    efi.canTouchEfiVariables = false;
  };

  networking = {
    hostName = "macbook";
    networkmanager.wifi.backend = "iwd";
  };

  hardware.bluetooth.enable = true;

  zramSwap.enable = true;

  system.stateVersion = "26.11";
}