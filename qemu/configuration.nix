{pkgs, ...}: {
  imports = [
    ./hardware-configuration.nix
    ../common.nix
  ];

  boot.loader.grub = {
    enable = true;
    device = "/dev/vda";
    useOSProber = true;
  };
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "qemu";

  services.qemuGuest.enable = true;
  services.spice-vdagentd.enable = true;
  services.spice-webdavd.enable = true;

  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PasswordAuthentication = true;
      PermitRootLogin = "no";
    };
  };

  environment.systemPackages = with pkgs; [
    spice-vdagent
    kitty.terminfo
  ];

  system.stateVersion = "26.11";
}
