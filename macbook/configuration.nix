{lib, ...}: {
  imports = [
    ./hardware-configuration.nix
    ./keyboard.nix
    ./display.nix
    ../common.nix
  ];

  home-manager.users.luiz = {
    imports = [./gestures.nix];
    programs.ghostty.settings = {
      font-size = 11;
      background-opacity = lib.mkForce 1;
      background-blur = lib.mkForce false;
    };
  };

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

  # services.pipewire.extraConfig.pipewire."51-disable-suspend" = {
  #   "node.rules" = [
  #     {
  #       matches = [
  #         {"node.name" = "~audio_effect.*";}
  #         {"node.name" = "~effect_output.*";}
  #       ];
  #       actions.update-props = {
  #         "session.suspend-timeout-seconds" = 0;
  #         "node.always-process" = true;
  #       };
  #     }
  #   ];
  # };

  services.pipewire.extraConfig.pipewire."99-quantum" = {
    "context.properties" = {
      "default.clock.quantum" = 2048;
      "default.clock.min-quantum" = 2048;
      "default.clock.max-quantum" = 2048;
    };
  };

  services.power-profiles-daemon.enable = false;
  services.tuned.enable = true;
}
