{ ... }:

{
  imports = [
    ./hardware.nix
    ./backup.nix
    ../../modules/nixos/default.nix
    ../../modules/nixos/gaming.nix
    ../../modules/nixos/virtualisation.nix
  ];

  networking.hostName = "athena";
  system.stateVersion = "26.05";
}
