{ pkgs, ... }:

{
  imports = [
    ./hardware.nix
    ./backup.nix
    ./home.nix
    ../../modules/nixos/default.nix
    ../../modules/nixos/gaming.nix
    ../../modules/nixos/virtualisation.nix
  ];

  environment.systemPackages = [
    (pkgs.orca-slicer.override { withNvidiaGLWorkaround = true; })
  ];

  networking.hostName = "athena";
  system.stateVersion = "26.05";
}
