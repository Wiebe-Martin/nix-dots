{ config, pkgs, ... }:

{
    home.packages = with pkgs; [
        gcc
        air
        templ
    ];

    programs.go = {
        enable = true;

        env = {
            GOPATH = "${config.xdg.dataHome}/go";
        };
    };
}
