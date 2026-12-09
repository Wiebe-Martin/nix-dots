{ pkgs, ... }:

{
    stylix = {
        base16Scheme = "${pkgs.base16-schemes}/share/themes/everforest-dark-hard.yaml";

        polarity = "dark";

        icons.package = pkgs.papirus-icon-theme.override { color = "green"; };

        image = ../../../walls/glt_gruvbox.png;
    };

    programs.nixvim.colorschemes.everforest = {
        enable = true;

        settings = {
            background = "hard";
            enable_italic = 1;
            transparent_background = 2;
        };
    };
}
