{ pkgs, ... }:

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
}
