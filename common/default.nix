{ ... }: {
  imports = [
    ./audio.nix
    ./desktop.nix
    ./locale.nix
    ./nix.nix
    ./packages.nix
    ./programs.nix
    ./ssh.nix
    ./users
  ];
}
