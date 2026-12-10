{ ... }: {
  programs.firefox.enable = true;

  # Bash completion scripts shipped by system packages.
  environment.pathsToLink = [ "/share/bash-completion" ];

  programs.mtr.enable = true;
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };
}
