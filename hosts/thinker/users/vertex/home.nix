{ ... }:
{
  imports = [
    ../../../../common/users/vertex/homeconfiguration.nix
    ./packages
  ];

  home.stateVersion = "24.05";
}
