{
    home.sessionVariables = {
        TERMINAL = "kitty";
    };

    programs.kitty = {
        enable = true;

        settings = {
            enable_audio_bell = false;
            window_margin_width = 5;
        };
    };
}
