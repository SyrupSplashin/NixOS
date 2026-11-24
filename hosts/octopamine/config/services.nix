{
  services = {
    xserver = {
      videoDrivers = [ "nvidia" ];
    };
    blueman = {
      enable = true;
    };
  };
  systemd.services.NetworkManager-wait-online.enable = false;
}
