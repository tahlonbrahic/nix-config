{ pkgs, ... }:

{
  users.users.tahlon = {
    description = "Tahlon Brahic";
    extraGroups = [ "dialout" "gamemode" "libvirtd" "netadmin" "network" "networkmanager" "podman" "seat" "video" "wheel" "wireshark" ];
    isNormalUser = true;
    packages = with pkgs; [
    ];
  };

  home-manager.users.tahlon = {
    home.stateVersion = "26.11";

    imports = [
      ../../modules/home-manager
    ];
  };
}
