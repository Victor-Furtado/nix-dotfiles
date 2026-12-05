{ ... }: {
  users.users.stolen = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };

  # Home Manager modules live under common/homemanager and are not prefixed
  # with home-manager.users.stolen, so the same config can be reused later.
  home-manager.users.stolen = import ./hm.nix;
}
