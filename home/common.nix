{
    inputs,
    config,
    pkgs,
    ...
}:

{
    imports = [
        ./themes/stylix.nix
    ];

    home.username = "martin";
    home.stateVersion = "25.11";

    xdg.enable = true;

    home.sessionVariables = {
        EDITOR = "nvim";
    };

    programs.home-manager.enable = true;
}
