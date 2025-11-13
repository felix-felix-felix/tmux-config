#!/bin/bash

# Get current hour in 24-hour format
HOUR=$(date +%H)

# Theme tracking file
THEME_FILE=~/.config/tmux/current_theme
CURRENT_THEME="none"
if [ -f "$THEME_FILE" ]; then
    CURRENT_THEME=$(cat "$THEME_FILE")
fi

# Between 7am and 7pm use day theme, otherwise use night theme
if [ "$HOUR" -ge 7 ] && [ "$HOUR" -lt 19 ]; then
    # Day theme - only switch if not already using it
    if [ "$CURRENT_THEME" != "day" ]; then
        echo "day" > "$THEME_FILE"
        
        # Set Catppuccin Latte theme
        tmux set -g @catppuccin_flavor 'latte'
        
        # Status bar settings for day theme
        tmux set -g status-bg '#eff1f5'
        tmux set -g status-fg '#4c4f69'
        
        tmux set -g status-left "#[fg=#1e66f5,bg=#eff1f5,bold] Session: #S #[fg=#df8e1d,bg=#eff1f5] | #[fg=#40a02b,bg=#eff1f5,bold]"
        
        tmux set -g status-right "#[fg=#1e66f5,bg=#eff1f5,bold] %a #[fg=#df8e1d,bg=#eff1f5] %d-%b-%Y #[fg=#40a02b,bg=#eff1f5,bold] %I:%M %p #[fg=#fe640b,bg=#eff1f5,bold] #(ping -c 1 8.8.8.8 >/dev/null 2>&1 && echo ✓ || echo ✗)"
        
        tmux setw -g window-status-format "#[fg=#4c4f69,bg=#eff1f5] #I: #W #[fg=#df8e1d,bg=#eff1f5]|"
        tmux setw -g window-status-current-format "#[fg=#40a02b,bg=#eff1f5,bold] #I: #W #[fg=#fe640b,bg=#eff1f5,bold]"
    fi
else
    # Night theme - only switch if not already using it
    if [ "$CURRENT_THEME" != "night" ]; then
        echo "night" > "$THEME_FILE"
        
        # Set Kanagawa Dragon theme
        tmux set -g @kanagawa-theme 'dragon'
        tmux set -g @kanagawa-ignore-window-colors true
        tmux set -g @kanagawa-show-location false
        tmux set -g @kanagawa-show-powerline false
        tmux set -g @kanagawa-show-flags false
        tmux set -g @kanagawa-network-bandwidth-show-interface false
        tmux set -g @kanagawa-show-left-icon session
        tmux set -g @kanagawa-hg-disable-status false
        
        # Status bar settings for night theme
        tmux set -g status-bg '#1f1f28'
        tmux set -g status-fg '#c8c093'
        
        tmux set -g status-left "#[fg=#7e9cd8,bg=#1f1f28,bold] Session: #S #[fg=#dca561,bg=#1f1f28] | #[fg=#98bb6c,bg=#1f1f28,bold]"
        
        tmux set -g status-right "#[fg=#7e9cd8,bg=#1f1f28,bold] %a #[fg=#dca561,bg=#1f1f28] %d-%b-%Y #[fg=#98bb6c,bg=#1f1f28,bold] %I:%M %p #[fg=#ff9e3b,bg=#1f1f28,bold] #(ping -c 1 8.8.8.8 >/dev/null 2>&1 && echo ✓ || echo ✗)"
        
        tmux setw -g window-status-format "#[fg=#c8c093,bg=#1f1f28] #I: #W #[fg=#dca561,bg=#1f1f28]|"
        tmux setw -g window-status-current-format "#[fg=#98bb6c,bg=#1f1f28,bold] #I: #W #[fg=#ff9e3b,bg=#1f1f28,bold]"
    fi
fi

