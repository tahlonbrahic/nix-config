{ lib, ... }:

{
  networking = {
    firewall = {
      enable = lib.mkDefault false;
    };

    networkmanager.enable = true;
  };
}
