{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    bottles
    wireguard-ui
    reaper
  ];
}
