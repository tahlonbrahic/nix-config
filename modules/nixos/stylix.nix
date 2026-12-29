{ pkgs, ... }:

{
  stylix = {
    base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-hard.yaml";

    cursor = {
      name = "Bibata-Modern-Classic";
      package = pkgs.bibata-cursors;
      size = 24;
    };

    enable = true;

    fonts = {
      emoji = {
        name = "Noto Color Emoji";
        package = pkgs.noto-fonts-color-emoji;
      };

      monospace = {
        name = "JetBrainsMono Nerd Font";
        package = pkgs.nerd-fonts.jetbrains-mono;
      };

      sansSerif = {
        name = "Inter";
        package = pkgs.inter;
      };

      serif = {
        name = "Inter";
        package = pkgs.inter;
      };

      sizes = {
        applications = 11;
        desktop = 11;
        popups = 11;
        terminal = 12;
      };
    };

    icons = {
      dark = "Gruvbox-Plus-Dark";
      enable = true;
      package = pkgs.gruvbox-plus-icons;
    };

    image = pkgs.fetchurl {
      hash = "sha256-j8ETdwDeQDDR3OJJXAY6qv+Kp/ptj0qnEy68McpmUxk=";
      url = "https://github.com/yukazakiri/themed-wallpapers/blob/master/gruvbox/wallhaven-rqod21.png?raw=true";
    };

    opacity = {
      applications = 0.94;
      terminal = 0.90;
    };
  };
}

