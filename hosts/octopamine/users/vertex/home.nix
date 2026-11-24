{ ... }:
{
  imports = [
    ../../../../common/users/vertex/homeconfiguration.nix
    ./packages
    ./config
  ];

  home.stateVersion = "24.05";
}
