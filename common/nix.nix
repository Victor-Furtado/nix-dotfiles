{ ... }: {
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Weekly store GC. Generations newer than 14 days stay available for rollback.
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  nixpkgs.config.allowUnfree = true;
}
