{
    programs.gallery-dl = {
        enable = true;

        settings = {
            extractor = {
                hiperdex = {
                    cookies = [
                        "chromium"
                        null
                        "gnomekeyring"
                    ];
                    user-agent = "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36";
                    cbz = true;
                };
            };
        };
    };
}
