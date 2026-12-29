{ config, pkgs, ... }:

{
    imports = [
        ./hardware-configuration.nix
        ./secrets.nix

        ../common.nix

        ../../modules/system/systemd-boot.nix
        ../../modules/system/locals.nix

        ../../modules/displaymanager/ly.nix

        ../../modules/windowmanager/hyprland.nix

        ../../modules/shell/zsh.nix

        ../../modules/net/networkmanager.nix
        ../../modules/net/tailscale.nix

        ../../modules/audio/pipewire.nix

        ../../modules/misc/smb.nix

        ../../modules/programs/nautilus.nix

        ../../modules/virtualization/virtmanager.nix
    ];

    networking.hostName = "thinkpadt14";

    programs.steam = {
        enable = true;
    };

    programs.dux-calendar = {
        enable = true;
        systemd.enable = true;
    };

    virtualisation.docker.enable = true;

    services = {
        fwupd.enable = true;
        gnome.gnome-keyring.enable = true;
        tlp.enable = true;
        tlp.pd.enable = true;
        upower.enable = true;
    };
}
