{ pkgs, lib, ... }:

let
    ponytail = import ../../lib/ponytail.nix pkgs;
    ponytailSkills = [
        "ponytail"
        "ponytail-audit"
        "ponytail-debt"
        "ponytail-gain"
        "ponytail-help"
        "ponytail-review"
    ];
in
{
    home.packages = with pkgs; [
        antigravity-acp
    ];

    programs.antigravity-cli = {
        enable = true;
        mutableSettings = true;
        settings.editorMode = "vim";

        skills = lib.genAttrs ponytailSkills (name: "${ponytail}/skills/${name}");
    };
}
