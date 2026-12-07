{ config, pkgs, ... }:

{
    imports = [
        ./hardware-configuration.nix
        ./drives.nix

        ../common.nix

        ../../modules/displaymanager/ly.nix

        # ../../modules/system/grub.nix
        ../../modules/system/lanzaboote.nix
        ../../modules/system/locals.nix

        ../../modules/audio/pipewire.nix

        ../../modules/shell/zsh.nix

        ../../modules/net/networkmanager.nix
        ../../modules/net/tailscale.nix

        ../../modules/windowmanager/hyprland.nix

        ../../modules/programs/nautilus.nix

        ../../modules/misc/smb.nix
    ];

    fileSystems."/".options = [
        "compress=zstd"
        "noatime"
    ];

    networking.hostName = "eva02";

    networking.firewall = {
        allowedTCPPorts = [
            25565
            3773
        ];
    };

    services = {
        btrfs.autoScrub.enable = true;
        openssh = {
            enable = true;
            settings = {
                PermitRootLogin = "no";
                PasswordAuthentication = false;
            };
        };
        teamviewer.enable = true;
        gnome.gnome-keyring.enable = true;
    };

    virtualisation.docker.enable = true;

    # Support standalone binaries downloaded by pnpm for project-pinned versions.
    programs.nix-ld.enable = true;

    programs.steam = {
        enable = true;
    };
    programs.gamemode.enable = true;
    # programs = {
    #     gamescope = {
    #         enable = true;
    #         # capSysNice = true;
    #     };
    #     steam.gamescopeSession.enable = true;
    # };
}
