{
    config,
    pkgs,
    inputs,
    ...
}:

{
    imports = [
        ../modules/misc/zram.nix
    ];

    nix.settings = {
        auto-optimise-store = true;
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

    programs.localsend = {
        enable = true;
        openFirewall = true;
    };

    environment.pathsToLink = [
        "/share/applications"
        "/share/xdg-desktop-portal"
        "/share/zsh"
    ];

    environment.systemPackages = with pkgs; [
        git
        vim
        wget
        curl
        unzip
        gzip
    ];

    fonts.packages = with pkgs; [
        noto-fonts-cjk-sans
        noto-fonts-cjk-serif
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

    networking.firewall.enable = true;

    services.earlyoom.enable = true;
    # Required by DMS to load ~/.face as the user avatar via org.freedesktop.Accounts.
    services.accounts-daemon.enable = true;

    nixpkgs.config.allowUnfree = true;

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
