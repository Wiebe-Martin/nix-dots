{
    config,
    lib,
    pkgs,
    ...
}:

let
    herdrPkg = config.programs.herdr.package;
    herdrSkill = "${herdrPkg}/share/skills/herdr/herdr";
    hasHerdrPkg = herdrPkg != null;
in
{
    home.packages = with pkgs; [
        jq
    ];

    programs.herdr = {
        enable = true;

        settings = {
            onboarding = false;

            theme = {
                name = "terminal";
            };

            ui.toast.delivery = "system";

            keys = {
                prefix = "ctrl+space";
                focus_pane_left = "alt+h";
                focus_pane_down = "alt+j";
                focus_pane_up = "alt+k";
                focus_pane_right = "alt+l";
                previous_tab = "alt+shift+h";
                next_tab = "alt+shift+l";
                previous_workspace = "alt+left";
                next_workspace = "alt+right";

                split_horizontal = "prefix+h";
                close_tab = "prefix+k";
                rename_tab = "prefix+r";
                resize_mode = "prefix+minus";

                navigate_workspace_up = "k";
                navigate_workspace_down = "j";
                command = [
                    {
                        key = "ctrl+h";
                        type = "popup";
                        command = "herdr-sessionizer";
                        width = "80%";
                        height = "80%";
                    }
                ];
            };
        };
    };

    programs.antigravity-cli.skills.herdr = lib.mkIf (
        config.programs.antigravity-cli.enable && hasHerdrPkg
    ) herdrSkill;

    programs.codex.skills.herdr = lib.mkIf (config.programs.codex.enable && hasHerdrPkg) herdrSkill;

    programs.opencode = lib.mkIf (config.programs.opencode.enable && hasHerdrPkg) {
        cli.plugins = [ "./herdr-opencode" ];
        skills.herdr = herdrSkill;
    };

    xdg.configFile = lib.mkIf (config.programs.opencode.enable && hasHerdrPkg) {
        "opencode/plugins/herdr-agent-state.js".source =
            "${herdrPkg}/share/herdr/integrations/opencode/herdr-agent-state.js";
        "opencode/herdr-tui-session.js".source =
            "${herdrPkg}/share/herdr/integrations/opencode/herdr-tui-session.js";
        "opencode/herdr-opencode/tui.js".source = "${herdrPkg}/share/herdr/integrations/opencode/tui.js";
        # Herdr 0.9.5 still checks tui.jsonc in `herdr integration status` alongside cli.json.
        "opencode/tui.jsonc".text = builtins.toJSON { plugin = [ "./herdr-tui-session.js" ]; };
    };
}
