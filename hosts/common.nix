{
    config,
    pkgs,
    inputs,
    ...
}:

{
    nix.settings = {
        substituters = [ "https://hyprland.cachix.org" ];
        trusted-substituters = [ "https://hyprland.cachix.org" ];
        trusted-public-keys = [ "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc=" ];
        experimental-features = [
            "nix-command"
            "flakes"
        ];
    };

    programs.nh = {
        enable = true;
        clean.enable = true;
        clean.extraArgs = "--keep-since 4d --keep 3";
        flake = "${config.users.users.martin.home}/nix-dots";
    };

    environment.pathsToLink = [
        "/share/applications"
        "/share/xdg-desktop-portal"
    ];

    environment.systemPackages = with pkgs; [
        git
        vim
        wget
        curl
        unzip
        gzip
    ];

    hardware = {
        bluetooth = {
            enable = true;
            powerOnBoot = true;
        };

        graphics = {
            enable = true;
            enable32Bit = true;
        };
    };

    networking.firewall = {
        enable = true;
        allowedTCPPorts = [
            80
            443
            53317
        ];
    };

    nixpkgs.config.allowUnfree = true;

    # shortcut: nixpkgs quotes the zlib path literally; remove once its Flutter wrapper is fixed.
    nixpkgs.overlays = [
        (_: prev: {
            localsend = prev.symlinkJoin {
                name = prev.localsend.name;
                inherit (prev.localsend) meta;
                paths = [ prev.localsend ];
                postBuild = ''
                    cp --remove-destination ${prev.localsend}/bin/localsend_app "$out/bin/localsend_app"
                    substituteInPlace "$out/bin/localsend_app" \
                        --replace-fail '"${prev.lib.makeLibraryPath prev.localsend.runtimeDependencies}"' '${prev.lib.makeLibraryPath prev.localsend.runtimeDependencies}' \
                        --replace-fail '$out/app/localsend/lib' '${prev.localsend}/app/localsend/lib'
                '';
            };
        })
    ];

    security.polkit.enable = true;

    services.displayManager = {
        defaultSession = "hyprland";
        ly = {
            enable = true;
        };
    };

    services.xserver.xkb = {
        layout = "eu";
        variant = "";
    };

    system.stateVersion = "25.11";

    users.users.martin = {
        isNormalUser = true;
        description = "Martin Wiebe";
        extraGroups = [
            "docker"
            "networkmanager"
            "wheel"
        ];
    };
}
