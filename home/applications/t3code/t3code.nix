{ config, ... }:

let
    colors = config.lib.stylix.colors.withHashtag;
in
{
    programs.t3code = {
        enable = true;

        mutableUserSettings = true;
        mutableClientSettings = true;
        mutableKeybindings = true;

        userSettings = {
            defaultAutoPull = true;
            idleCompaction = "onReturn";
            projectSettingsFolded = true;
            defaultModelSelection = {
                instanceId = "antigravity";
                model = "gemini-4-neon";
            };
            favorites = [
                {
                    provider = "antigravity";
                    model = "gemini-4-neon";
                }
                {
                    provider = "codex";
                    model = "gpt-6.2-sol";
                }
                {
                    provider = "antigravity";
                    model = "claude-opus-5-5";
                }
                {
                    provider = "antigravity";
                    model = "claude-sonnet-5-5";
                }
                {
                    provider = "antigravity";
                    model = "gemini-4-carbon";
                }
                {
                    provider = "codex";
                    model = "gpt-6.2-astra";
                }
            ];
            providerInstances = {
                claudeAgent = {
                    driver = "claudeAgent";
                    enabled = false;
                };
                antigravity = {
                    driver = "antigravity";
                    displayName = "Antigravity";
                    enabled = true;
                };
            };
        };

        clientSettings = {
            fontFamilyCode = config.stylix.fonts.monospace.name;
            fontFamilySans = config.stylix.fonts.sansSerif.name;
            fontSizeInterface = 16;
            fontSizePrompt = 14;
            fontSizeCode = 13;
            fontSizeTerminal = 12;
            diffFilesCollapsed = true;
            diffIgnoreWhitespace = true;
            diffLayout = "stacked";
            sidebarProjectGroupingMode = "repository";
            confirmQuit = "hold";
            confirmThreadDelete = true;
            wordWrap = true;
            showSkillsInSlashMenu = true;
            browserSearchEngine = "duckduckgo";
            timestampFormat = "locale";
        };

        themes.stylix = {
            name = "Stylix";
            appearance = config.stylix.polarity;
            canvas = colors.base00;
            accent = colors.base0D;
        };
    };
}
