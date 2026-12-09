{
    programs.git = {
        enable = true;
        ignores = [
            ".mypy_cache/"
            ".ropeproject/"
            "*.backup"
            ".DS_Store"
        ];
        settings = {
            user = {
                name = "Martin Wiebe";
                email = "m.wiebe311204@gmail.com";
            };
            init.defaultBranch = "main";
            push = {
                autoSetupRemote = true;
            };
            pull = {
                rebase = true;
            };
            fetch = {
                prune = true;
            };
            diff = {
                algorithm = "histogram";
            };
            merge = {
                conflictStyle = "zdiff3";
            };
            rerere = {
                enabled = true;
            };
        };
    };

    programs.delta = {
        enable = true;
        enableGitIntegration = true;
    };
}
