{ inputs, ... }:

{
  environment.pathsToLink = [ "/share/applications" "/share/xdg-desktop-portal" ];

  home-manager = {
    extraSpecialArgs = { inherit inputs; };
  };
}
