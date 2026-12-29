{ ... }:

{
  imports = [
    ./hardware.nix
    ./backup.nix
    ../../modules/common
    ../../modules/desktop
    ../../modules/gaming.nix
    ../../modules/virtualisation.nix
  ];

  networking.hostName = "athena";

  home-manager.users.tahlon.home.stateVersion = "26.11";

  system.stateVersion = "26.05";
}
