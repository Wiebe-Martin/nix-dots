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
