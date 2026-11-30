{
    config,
    inputs,
    pkgs,
    ...
}:

{
    imports = [ inputs.sops-nix.nixosModules.sops ];

    environment.systemPackages = [ pkgs.sops ];

    home-manager.users.martin.home.file.".ssh/id_ed25519.pub".source = ./id_ed25519.pub;

    sops = {
        defaultSopsFile = ./thinkpadt14.json;
        defaultSopsFormat = "json";
        age.keyFile = "/var/lib/sops-nix/key.txt";
        secrets = {
            ssh_private_key = {
                owner = "martin";
                path = "/home/martin/.ssh/id_ed25519";
            };
            smb_credentials = {
                path = "/etc/nixos/smb-secrets";
                mode = "0600";
            };
            martin_password_hash.neededForUsers = true;
            root_password_hash.neededForUsers = true;
        };
    };

    users.mutableUsers = false;
    users.users.martin.hashedPasswordFile = config.sops.secrets.martin_password_hash.path;
    users.users.root.hashedPasswordFile = config.sops.secrets.root_password_hash.path;
}
