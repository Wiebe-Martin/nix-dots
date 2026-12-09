{ pkgs, ... }:

let
    ponytail = import ../../lib/ponytail.nix pkgs;
in
{
    programs.codex = {
        enable = true;

        plugins = [
            ponytail
        ];

        mutableSettings = true;

        settings = {
            sandbox_mode = "workspace-write";
            sandbox_workspace_write.network_access = true;
            tui = {
                vim_mode_default = true;
                theme = "gruvbox-dark";
            };
            desktop = {
                open-link-in-target-preference = "external-browser";
                open-local-url-in-target-preference = "external-browser";
            };
        };
    };
}
