let
    esc = builtins.fromJSON ''"\u001b"'';
in
{
    programs.fastfetch = {
        enable = true;

        settings = {
            logo = {
                source = "nixos_small";
                padding = {
                    top = 2;
                    right = 4;
                    left = 2;
                };
            };

            modules = [
                "break"
                {
                    type = "custom";
                    format = "${esc}[90m┌──────────────────────Hardware──────────────────────┐";
                }
                {
                    type = "host";
                    key = " PC";
                    keyColor = "green";
                }
                {
                    type = "cpu";
                    key = "│ ├";
                    showPeCoreCount = true;
                    keyColor = "green";
                }
                {
                    type = "gpu";
                    key = "│ ├";
                    detectionMethod = "pci";
                    keyColor = "green";
                }
                {
                    type = "display";
                    key = "│ ├󱄄";
                    keyColor = "green";
                }
                {
                    type = "disk";
                    key = "│ ├󰋊";
                    keyColor = "green";
                }
                {
                    type = "memory";
                    key = "│ ├";
                    keyColor = "green";
                }
                {
                    type = "swap";
                    key = "└ └󰓡 ";
                    keyColor = "green";
                }
                {
                    type = "custom";
                    format = "${esc}[90m└────────────────────────────────────────────────────┘";
                }
                "break"
                {
                    type = "custom";
                    format = "${esc}[90m┌──────────────────────Software──────────────────────┐";
                }
                {
                    type = "os";
                    key = " OS";
                    keyColor = "blue";
                }
                {
                    type = "kernel";
                    key = "│ ├";
                    keyColor = "blue";
                }
                {
                    type = "wm";
                    key = "│ ├";
                    keyColor = "blue";
                }
                {
                    type = "shell";
                    key = "│ ├";
                    keyColor = "blue";
                }
                {
                    type = "terminal";
                    key = "│ ├";
                    keyColor = "blue";
                }
                {
                    type = "packages";
                    key = "│ ├󰏖";
                    keyColor = "blue";
                }
                {
                    type = "terminalfont";
                    key = "│ ├";
                    keyColor = "blue";
                }
                {
                    type = "uptime";
                    key = "└ └󱫐";
                    keyColor = "blue";
                }
                {
                    type = "custom";
                    format = "${esc}[90m└────────────────────────────────────────────────────┘";
                }
                "break"
            ];
        };
    };
}
