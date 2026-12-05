# Lenovo V14 G2 ITL. Host-specific settings live here; shared settings are in ../../common.
{ ... }: {
  imports = [
    ./hardware-configuration.nix
    ../../common
  ];

  networking.hostName = "nix-14G2ITL";
  networking.networkmanager.enable = true;
  networking.networkmanager.dns = "none";
  networking.networkmanager.settings.main.rc-manager = "unmanaged";
  networking.nameservers = [
    "1.1.1.1"
    "8.8.8.8"
    "1.0.0.1"
    "8.8.4.4"
  ];
  networking.resolvconf.dnsSingleRequest = true;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  system.stateVersion = "26.05";
}
