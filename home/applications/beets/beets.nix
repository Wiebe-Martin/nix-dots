{
    programs.beets = {
        enable = true;

        settings = {
            directory = "~/Tank/Media/Media/Music";
            library = "~/Music/musiclibrary.db";

            import = {
                move = true;
            };

            plugins = [
                "musicbrainz"
                "fetchart"
                "lyrics"
            ];
        };
    };
}
