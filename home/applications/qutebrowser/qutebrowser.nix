{ lib, pkgs, ... }:

{
    programs.qutebrowser = {
        enable = true;
        loadAutoconfig = true;

        searchEngines = {
            DEFAULT = "https://duckduckgo.com/?q={}";
            "!aw" = "https://wiki.archlinux.org/?search={}";
            "!apkg" = "https://archlinux.org/packages/?sort=&q={}&maintainer=&flagged=";
            "!gh" = "https://github.com/search?o=desc&q={}&s=stars";
            "!yt" = "https://www.youtube.com/results?search_query={}";
            "!gw" = "https://wiki.gentoo.org/index.php?title=Special%3ASearch&search={}&go=Go";
            "!gpkg" = "https://packages.gentoo.org/packages/search?q={}";
            "!gurpkg" = "https://gpo.zugaina.org/Search?search={}";
            "!np" = "https://search.nixos.org/packages?channel=unstable&query={}";
            "!no" = "https://search.nixos.org/options?channel=unstable&query={}";
            "!nw" = "https://wiki.nixos.org/wiki/{}";
        };

        quickmarks = {
            ChatGPT = "https://chatgpt.com/";
            Homarr = "https://homarr.wiebe-martin.duckdns.org/";
        };

        keyBindings = {
            normal = {
                "<Ctrl+/>" = "hint links spawn --detach mpv {hint-url}";
                ",M" = "hint links spawn mpv {hint-url}";
                ",m" = "spawn mpv {url}";
                "J" = "tab-prev";
                "K" = "tab-next";
            };
        };

        greasemonkey = [
            (pkgs.writeText "yt-ads.js" (builtins.readFile ./greasemonkey/yt-ads.js))
        ];

        settings = {
            auto_save.session = true;

            tabs = {
                width = "7%";
                title.format = "{audio}{current_title}";
                show = "multiple";
            };

            completion.open_categories = [
                "searchengines"
                "quickmarks"
                "bookmarks"
                "history"
                "filesystem"
            ];

            fonts.web.size.default = lib.mkForce 20;

            colors.webpage.darkmode = {
                enabled = true;
                algorithm = "lightness-cielab";
                policy.images = "never";
            };

            content = {
                webgl = false;
                canvas_reading = false;
                geolocation = false;
                webrtc_ip_handling_policy = "default-public-interface-only";
                cookies = {
                    accept = "all";
                    store = true;
                };
                blocking = {
                    enabled = true;
                    method = "adblock";
                    adblock.lists = [
                        "https://github.com/uBlockOrigin/uAssets/raw/master/filters/legacy.txt"
                        "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters.txt"
                        "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters-2020.txt"
                        "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters-2021.txt"
                        "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters-2022.txt"
                        "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters-2023.txt"
                        "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters-2024.txt"
                        "https://github.com/uBlockOrigin/uAssets/raw/master/filters/badware.txt"
                        "https://github.com/uBlockOrigin/uAssets/raw/master/filters/privacy.txt"
                        "https://github.com/uBlockOrigin/uAssets/raw/master/filters/badlists.txt"
                        "https://github.com/uBlockOrigin/uAssets/raw/master/filters/annoyances.txt"
                        "https://github.com/uBlockOrigin/uAssets/raw/master/filters/annoyances-cookies.txt"
                        "https://github.com/uBlockOrigin/uAssets/raw/master/filters/annoyances-others.txt"
                        "https://github.com/uBlockOrigin/uAssets/raw/master/filters/quick-fixes.txt"
                        "https://github.com/uBlockOrigin/uAssets/raw/master/filters/resource-abuse.txt"
                        "https://github.com/uBlockOrigin/uAssets/raw/master/filters/unbreak.txt"
                    ];
                };
            };

            window.transparent = true;
        };

        perDomainSettings = {
            "file://*".colors.webpage.darkmode.enabled = false;
            "accounts.google.com".content.headers.user_agent =
                "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36";
        };

        extraConfig = ''
            c.tabs.padding = {"top": 5, "bottom": 5, "left": 9, "right": 9}
        '';
    };
}
