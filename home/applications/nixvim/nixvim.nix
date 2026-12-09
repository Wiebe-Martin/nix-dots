{
    pkgs,
    config,
    inputs,
    ...
}:

{
    imports = [
        ./core/keymaps.nix
        ./core/options.nix

        ./plugins/treesitter.nix
        ./plugins/oil.nix
        ./plugins/indent-blankline.nix
        ./plugins/snacks.nix
        ./plugins/lualine.nix
        ./plugins/tmux.nix
        ./plugins/treesitter-context.nix
        ./plugins/blink.nix
        ./plugins/harpoon.nix
        ./plugins/lsp.nix
        ./plugins/conform.nix
        ./plugins/misc.nix
        ./plugins/dap.nix
        ./plugins/gitsigns.nix

        # ./colorshemes/gruvbox.nix
    ];

    enable = true;

    nixpkgs.useGlobalPackages = true;

    extraPackages = with pkgs; [
        ghostscript
        stylua
        black
        prettier
        shfmt
        clang-tools
        gotools
    ];
}
