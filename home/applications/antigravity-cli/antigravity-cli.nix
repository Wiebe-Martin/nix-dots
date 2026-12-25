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
            agentMode = "auto";
            enableTerminalSandbox = true;
            toolPermission = "proceed-in-sandbox";
        };
        permissions = {
            # Bind-mount Nix paths read-only so sbox can re-exec agy and run NixOS binaries.
            allow = [
                "read_file(/nix/store)"
                "read_file(/nix/var/nix/profiles)"
                "read_file(/run/current-system)"
            ];
            deny = [
                "read_file(/home/martin/.ssh)"
                "read_file(/home/martin/.aws)"
                "read_file(/home/martin/.gnupg)"
                "read_file(/home/martin/Dev/personal-website/.env)"
                "read_file(/home/martin/Dev/personal-website/data)"
                "command(rm -rf)"
                "command(sudo)"
                "command(regex:git\\s+.*--hard)"
                "command(git checkout --)"
                "command(git clean)"
                "command(git restore)"
                "command(git stash drop)"
                "command(git stash clear)"
                "command(regex:git\\s+push\\s+.*(--force|-f))"
                "command(gh pr merge)"
                "command(regex:gh\\s+api\\s+.*merge)"
            ];
        };

        skills = lib.genAttrs ponytailSkills (name: "${ponytail}/skills/${name}");
    };
}
