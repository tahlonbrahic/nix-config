{ inputs, ... }:

{
  environment.pathsToLink = [ "/share/applications" "/share/xdg-desktop-portal" ];

  home-manager = {
    # hands `inputs` to the Home Manager modules
    extraSpecialArgs = { inherit inputs; };

    users.tahlon.imports = [ ../home-manager ];
  };
}
