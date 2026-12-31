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

        ../../home/services/rclone-drive.nix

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

        ../../home/applications/opencode/opencode.nix
        ../../home/applications/codex/codex.nix
        ../../home/applications/antigravity-cli/antigravity-cli.nix
        ../../home/applications/t3code/t3code.nix
        ../../home/applications/playwright-cli/playwright-cli.nix
        ../../home/applications/btop/btop.nix
        ../../home/applications/fastfetch/fastfetch.nix
        ../../home/applications/herdr/herdr.nix
        ../../home/applications/vesktop/vesktop.nix
        ../../home/applications/beets/beets.nix
        ../../home/applications/gallery-dl/gallery-dl.nix

        # ../../home/applications/qutebrowser/qutebrowser.nix
        ../../home/applications/firefox/firefox.nix

        ../../home/applications/go/go.nix
    ];

    home.packages = with pkgs; [
        proton-vpn
        sqlit-tui
        xdg-utils
        yaru-theme
        jdk
        ffmpeg

        tor-browser
        heroic
        jellyfin-desktop
        spotify
        mpv
        eden
        lunar-client
        prismlauncher
        gimp
        teamviewer
        chatgpt
        antigravity-hub
        qbittorrent
        whatsapp-electron

        pnpm_12
        nodejs_26
    ];

    home.pointerCursor.enable = true;
}
