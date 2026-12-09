{ config, lib, ... }:

{
    programs.opencode = {
        enable = true;

        # Stylix still sets programs.opencode.tui (OpenCode 1); clear it so OpenCode 2
        # uses cli.json cleanly without warnings while keeping Stylix's themes.stylix.
        tui = lib.mkForce { };

        validateFiles.cli = true;

        cli = {
            theme = {
                name = "stylix";
                mode = config.stylix.polarity;
            };
            keybinds = {
                leader = "space";
            };
            plugins = [ "vimcode@git+https://github.com/oribarilan/vimcode.git#v0.19.1" ];
        };
    };
}
