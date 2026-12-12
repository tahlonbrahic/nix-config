{ pkgs, ... }:
{
  home-manager = {
    users = {
      "tahlon" = {
        home.packages = with pkgs; [ ];
        frostbite = {
          programs = {
            git = {
              enable = true;
              userName = "Tahlon Brahic";
              userEmail = "tahlonbrahic@proton.me";
            };
            gpg.enable = false;
          };
          security.keepassxc.enable = true;
        };
      };
    };
  };
}
