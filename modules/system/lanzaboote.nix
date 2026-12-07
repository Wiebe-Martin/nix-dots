{ inputs, lib, ... }:

{
    imports = [
        inputs.lanzaboote.nixosModules.lanzaboote
    ];

    boot.lanzaboote = {
        enable = true;
        pkiBundle = "/var/lib/sbctl";
        configurationLimit = 5;
    };
    boot.loader.systemd-boot.enable = lib.mkForce false;
}
