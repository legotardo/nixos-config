{
  imports = [
    ./hardware-configuration.nix
    ./keyboard.nix
    ../common.nix
  ];

  hardware.asahi.enable = true;

  boot.kernelParams = ["appledrm.show_notch=1"];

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
