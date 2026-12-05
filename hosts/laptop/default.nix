# Lenovo V14 G2 ITL. Host-specific settings live here; shared settings are in ../../common.
{ ... }: {
  imports = [
    ./hardware-configuration.nix
    ../../common
  ];

  networking.hostName = "nix-14G2ITL";
  networking.networkmanager.enable = true;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  system.stateVersion = "26.05";
}
