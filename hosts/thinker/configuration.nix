{ ... }:
{
  imports = [
    ./hardware-configuration-laptop.nix
    ../../common/sysconfiguration.nix
    ./config
  ];
}
