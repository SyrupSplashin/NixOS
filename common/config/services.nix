{
  services = {
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
    printing.enable = true;
    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };
    openssh = {
      enable = true;
    };
    xserver = {
      enable = true;
      xkb = {
        layout = "us";
      };
    };
    displayManager = {
      gdm.enable = true;
    };
    desktopManager = {
      gnome.enable = true;
    };
    gnome = {
      gnome-keyring.enable = true;
      # gcr-ssh-agent.enable = false;
    };
    resolved = {
      enable = true;
    };
    tailscale = {
      enable = true;
      useRoutingFeatures = "client";
    };
    flatpak = {
      enable = true;
    };
  };
}
