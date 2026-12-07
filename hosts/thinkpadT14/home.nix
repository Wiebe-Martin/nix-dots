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
        ../../home/services/rclone-drive.nix

        ../../home/themes/theme/gruvbox.nix

        ../../home/applications/zsh/zsh.nix
        ../../home/applications/tmux/tmux.nix
        ../../home/applications/nixvim/nvim.nix
        ../../home/applications/git/git.nix
        ../../home/applications/git/gh.nix
        ../../home/applications/tmux-sessionizer/tmux-sessionizer.nix

        ../../home/applications/hyprland/hyprland.nix
        ../../home/applications/dms/dms.nix

        ../../home/applications/kitty/kitty.nix
        ../../home/applications/zathura/zathura.nix
        ../../home/applications/loupe/loupe.nix

        ../../home/applications/codex/codex.nix
        ../../home/applications/opencode/opencode.nix
        ../../home/applications/btop/btop.nix
        ../../home/applications/herdr/herdr.nix

        ../../home/applications/qutebrowser/qutebrowser.nix
        ../../home/applications/firefox/firefox.nix
    ];

    home.packages = with pkgs; [
        # fractal
        proton-vpn
        fastfetch
        sqlit-tui
        xdg-utils
        yaru-theme
        adw-gtk3
        jdk
        ffmpeg
        rclone

        freerdp
        rpi-imager
        spotify
        osu-lazer-bin
        ripes
        t3code
        antigravity-ide
        chatgpt

        antigravity-cli
        antigravity-acp
        lazygit
        lazydocker

        libxau
        brightnessctl

        pnpm_12
        nodejs_26
    ];

    home.sessionVariables = {
        TERMINAL = "kitty";
    };

    home.pointerCursor.enable = true;
}
