{ pkgs, inputs, ... }:

{
    stylix = {
        base16Scheme = "${pkgs.base16-schemes}/share/themes/dracula.yaml";

        polarity = "dark";

        icons.package = pkgs.papirus-icon-theme.override { color = "violet"; };

        image = ../../../walls/wallhaven-mpzlq1_1920x1080.png;
    };

    programs.nixvim.colorschemes.dracula = {
        enable = true;

        settings = {
            bold = true;
            italic = true;
        };
    };
}
