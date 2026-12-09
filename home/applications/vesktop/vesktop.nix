{
    programs.vesktop = {
        enable = true;

        mutableSettings = true;

        settings = {
            discordBranch = "stable";
            minimizeToTray = true;
            arRPC = true;
        };

        vencord = {
            mutableSettings = true;
        };
    };
}
