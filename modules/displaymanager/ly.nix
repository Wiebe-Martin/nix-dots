{
    services.displayManager.ly = {
        enable = true;
        settings = {
            # shortcut: nixpkgs still reads this for TTYPath. Remove once the module is fixed.
            tty = 1;
            animation = "dur_file";
            dur_file_path = "${../../walls/blackhole-smooth-240x67.dur}";
            colormix_col1 = "0x00FF0000";
            colormix_col2 = "0x000000FF";
            colormix_col3 = "0x20000000";
        };
    };
}
