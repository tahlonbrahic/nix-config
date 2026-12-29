{ ... }:

# Contains all common modules
# Non-common modules must be imported seperately
{
  imports = [
    ./apps.nix
    ./audio.nix
    ./cli.nix
    ./home-manager.nix
    ./hyprland.nix
    ./nix.nix
    ./sddm.nix
    ./smartcard.nix
    ./stylix.nix
    ./system.nix
    ./users.nix
  ];
}
