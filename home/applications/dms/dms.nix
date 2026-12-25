{
    inputs,
    pkgs,
    lib,
    config,
    ...
}:

{
    imports = [
        inputs.dms.homeModules.dank-material-shell
        inputs.dms-plugin-registry.homeModules.default
    ];

    home.packages = with pkgs; [
        dux-calendar
    ];

    home.sessionVariables = {
        DESKTOP_SHELL_COMMAND = "dms run";
        APP_LAUNCHER = "dms ipc call spotlight toggle";
        LOCK_SCREEN = "dms ipc call lock lock";
        POWER_MENU = "dms ipc call powermenu toggle";
    };

    home.file.".face".source = ./avatar.png;

    programs.dank-material-shell = {
        enable = true;

        managePluginSettings = true;

        plugins = {
            dankscale.enable = config.my.host.isLaptop;
            tlpControl.enable = config.my.host.isLaptop;
            tlpPowerProfile.enable = config.my.host.isLaptop;
            emojiLauncher.enable = true;
            aiQuotas = {
                enable = true;

                settings = {
                    claudeEnabled = false;
                    codexEnabled = true;
                    copilotEnabled = false;
                    openCodeEnabled = false;
                    zaiEnabled = false;
                    kimiEnabled = false;
                    deepSeekEnabled = false;
                    openRouterEnabled = false;
                    mistralEnabled = false;
                    grokEnabled = false;
                    antigravityEnabled = true;
                };
            };
        };

        settings = {
            fontWeight = 700;
            fontScale = 1;

            iconThemeDark = config.stylix.icons.dark;
            iconThemeLight = config.stylix.icons.light;
            iconThemePerMode = true;

            useAutoLocation = true;

            calendarBackend = "dankcal";

            dmsWindowsFloatingSeeded = [ "hyprland" ];

            matugenTemplateGtk = false;
            matugenTemplateNiri = false;
            matugenTemplateHyprland = false;
            matugenTemplateMangowc = false;
            matugenTemplateQt5ct = false;
            matugenTemplateQt6ct = false;
            matugenTemplateFirefox = false;
            matugenTemplatePywalfox = false;
            matugenTemplateZenBrowser = false;
            matugenTemplateVesktop = false;
            matugenTemplateVencord = false;
            matugenTemplateEquibop = false;
            matugenTemplateGhostty = false;
            matugenTemplateKitty = false;
            matugenTemplateFoot = false;
            matugenTemplateAlacritty = false;
            matugenTemplateNeovim = false;
            matugenTemplateWezterm = false;
            matugenTemplateDgop = false;
            matugenTemplateKcolorscheme = false;
            matugenTemplateVscode = false;
            matugenTemplateEmacs = false;
            matugenTemplateZed = false;

            radiusStrength = 0;

            dockConfigs = [
                {
                    id = "dock";
                    name = "Dock";
                    enabled = false;
                }
            ];

            barConfigs = [
                {
                    id = "default";
                    name = "Main Bar";
                    position = 0;
                    leftWidgets = [
                        "launcherButton"
                        {
                            id = "workspaceSwitcher";
                            enabled = true;
                            showWorkspaceName = true;
                            showWorkspaceApps = true;
                            groupWorkspaceApps = false;
                        }
                        "focusedWindow"
                    ];
                    centerWidgets = [
                        {
                            id = "music";
                            enabled = true;
                            mediaSize = 1;
                        }
                        "clock"
                        "weather"
                    ];
                    rightWidgets = [
                        "systemTray"
                    ]
                    ++ lib.optionals config.my.host.isLaptop [
                        "dankscale"
                        {
                            id = "battery";
                            enabled = true;
                            batteryStyle = "icon";
                        }
                    ]
                    ++ [
                        {
                            id = "aiQuotas";
                            enabled = true;
                        }
                        {
                            id = "sysmon";
                            enabled = false;
                            metrics = [
                                {
                                    device = "cpu";
                                    vals = [ "usage" ];
                                    graph = false;
                                    on = true;
                                }
                                {
                                    device = "memory";
                                    vals = [ "used" ];
                                    graph = false;
                                    on = true;
                                }
                            ];
                        }
                        {
                            id = "controlCenterButton";
                            enabled = true;
                            showAudioPercent = true;
                            showMicIcon = false;
                        }
                        "notificationButton"
                    ];

                    enabled = true;
                    visible = true;
                    spacing = 4;
                    transparency = 0.6;

                    squareCorners = true;

                    borderEnabled = true;
                    borderColor = "primary";
                    borderOpacity = 0.1;

                    widgetOutlineEnabled = true;
                    widgetOutlineColor = "primary";
                    widgetOutlineOpacity = 0.15;
                    widgetOutlineThickness = 1;
                    widgetTransparency = 1;

                    popupTransparency = 1;

                    fontScale = 1;
                    iconScale = 1;
                }
            ];
        };
    };
}
