{ pkgs, inputs, ... }:

{
    stylix = {
        base16Scheme = "${pkgs.base16-schemes}/share/themes/tokyo-night-dark.yaml";

        polarity = "dark";

        icons.package = pkgs.papirus-icon-theme.override { color = "blue"; };

        image = ../../../walls/wallhaven-mpzlq1_1920x1080.png;
    };

    programs.nixvim.colorschemes.tokyonight = {
        enable = true;

        settings = {
            style = "night";

            transparent = true;
        };
    };
}
