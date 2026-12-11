{ lib, pkgs, ... }: {
  programs.hyprland.enable = true;

  services.greetd = {
    enable = true;
    useTextGreeter = true;
    settings.default_session.command = "${lib.getExe pkgs.tuigreet} --time --remember --cmd ${lib.getExe' pkgs.hyprland "start-hyprland"}";
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

  fonts.packages = with pkgs; [
    jetbrains-mono
    nerd-fonts.jetbrains-mono
  ];

  environment.systemPackages = with pkgs; [
    bluetui
    brightnessctl
    btop
    wiremix
    gtk-engine-murrine
    (colloid-gtk-theme.override {
      themeVariants = [ "green" ];
      colorVariants = [ "dark" ];
      tweaks = [ "black" "rimless" ];
    })
  ];
}
