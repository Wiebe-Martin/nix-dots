{ pkgs, ... }:

let
    gruvbox-tmux = pkgs.tmuxPlugins.mkTmuxPlugin {
        pluginName = "gruvbox";
        version = "1.0";
        src = pkgs.fetchFromGitLab {
            owner = "motaz-shokry";
            repo = "gruvbox-tmux";
            rev = "da6b7556937476ec93ac059f46d483139f9cf233";
            sha256 = "KSDf7UBzByPIbjyEdGdnbKmlqYwmur3bwcKM2nqgcpE=";
        };
    };
in
{
    programs.tmux = {
        enable = true;
        terminal = "tmux-256color";

        baseIndex = 1;
        prefix = "C-Space";
        keyMode = "vi";
        escapeTime = 0;
        focusEvents = true;
        mouse = true;

        plugins = with pkgs; [
            tmuxPlugins.sensible
            {
                plugin = tmuxPlugins.vim-tmux-navigator;
                extraConfig = ''
                    set -g @vim_navigator_mapping_left "M-h"
                    set -g @vim_navigator_mapping_right "M-l"
                    set -g @vim_navigator_mapping_up "M-k"
                    set -g @vim_navigator_mapping_down "M-j"
                    set -g @vim_navigator_mapping_prev ""
                '';
            }
            tmuxPlugins.yank
            tmuxPlugins.resurrect
            {
                plugin = gruvbox-tmux;
                extraConfig = ''
                    set -g @gruvbox-tmux_transparent 1
                '';
            }
        ];

        extraConfig = ''
            set -g detach-on-destroy off

            # Keybindings
            bind -n M-H previous-window
            bind -n M-L next-window

            bind -n M-Right switch-client -n
            bind -n M-Left switch-client -p

            bind-key f run-shell "tmux neww tmux-sessionizer"

            bind-key -T copy-mode-vi v send-keys -X begin-selection
            bind-key -T copy-mode-vi C-v send-keys -X rectangle-toggle
            bind-key -T copy-mode-vi y send-keys -X copy-selection-and-cancel

            # Pane Controls
            bind h split-window -v -c "#{pane_current_path}"
            bind v split-window -h -c "#{pane_current_path}"
            bind x kill-pane

            # Window navigation
            bind r command-prompt -I "#W" "rename-window -- '%%'"
            bind c new-window -c "#{pane_current_path}"
            bind k kill-window
        '';
    };
}
