{ pkgs, ... }:

{
  users.users.tahlon = {
    description = "Tahlon Brahic";
    extraGroups = [ "dialout" "gamemode" "libvirtd" "netadmin" "network" "networkmanager" "podman" "seat" "video" "wheel" "wireshark" ];
    isNormalUser = true;

    packages = with pkgs; [
      tree
    ];
  };

  home-manager = {
    useGlobalPkgs = true;

    useUserPackages = true;
  };
}

