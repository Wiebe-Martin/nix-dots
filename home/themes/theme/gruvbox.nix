{ pkgs, ... }:

{
    stylix = {
        base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-material-dark-hard.yaml";

        polarity = "dark";

        icons.package = pkgs.papirus-icon-theme.override { color = "yellow"; };

        image = ../../../walls/rocket-launch.jpg;

        cursor = {
            name = "everforest-cursors";
            package = pkgs.everforest-cursors;
            size = 16;
        };
    };

    programs.nixvim.colorschemes.gruvbox-material = {
        enable = true;

        settings = {
            enable_bold = 1;
            enable_italic = 1;
            transparent_background = 2;
        };
    };
}
