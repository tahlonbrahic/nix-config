{ ... }:

# Contains all common modules
# Non-common modules must be imported seperately
{
  imports = [
    ./apps.nix
    ./audio.nix
    ./cli.nix
    ./display.nix
    ./home-manager.nix
    ./network.nix
    ./nix.nix
    ./security.nix
    ./sddm.nix
    ./smartcard.nix
    ./stylix.nix
    ./system.nix
    ./users.nix
  ];
}
