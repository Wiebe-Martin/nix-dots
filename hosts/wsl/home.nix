{
    inputs,
    config,
    pkgs,
    lib,
    ...
}:

{
    imports = [
        ../../home/common.nix

        ../../home/themes/theme/gruvbox.nix

        ../../home/applications/zsh/zsh.nix
        ../../home/applications/tmux/tmux.nix
        ../../home/applications/nixvim/nvim.nix
        ../../home/applications/git/git.nix
        ../../home/applications/git/gh.nix
        ../../home/applications/tmux-sessionizer/tmux-sessionizer.nix

        ../../home/applications/opencode/opencode.nix
        ../../home/applications/playwright-cli/playwright-cli.nix
        ../../home/applications/btop/btop.nix
        ../../home/applications/fastfetch/fastfetch.nix
    ];

    stylix = {
        autoEnable = false;
        icons.enable = lib.mkForce false;
        targets = {
            bat.enable = true;
            btop.enable = true;
            fzf.enable = true;
            opencode.enable = true;
            starship.enable = true;
        };
    };

    home.packages = with pkgs; [
        sqlit-tui
        jdk
        ffmpeg

        lazygit
        lazydocker

        unzip
    ];
}
