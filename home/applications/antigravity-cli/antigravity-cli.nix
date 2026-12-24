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
        settings = {
            editorMode = "vim";
            altScreenMode = "always";
        };
        # Bind-mount Nix paths read-only so sbox can re-exec agy and run NixOS binaries.
        permissions.allow = [
            "read_file(/nix/store)"
            "read_file(/nix/var/nix/profiles)"
            "read_file(/run/current-system)"
        ];

        skills = lib.genAttrs ponytailSkills (name: "${ponytail}/skills/${name}");
    };
}
