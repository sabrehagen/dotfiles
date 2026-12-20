# Silence git clone warnings until $HOME/.gitconfig exists
sudo git config --system init.defaultBranch master

# Clone vcsh config first to prevent file conflicts during subsequent dotfiles clones
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-vcsh.git

# Clone ssh dotfiles to enable ssh multiplexing
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-ssh.git

# Clone dotfiles
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-alacritty.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-alsa.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-ardour.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-autorandr.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-btm.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-btop.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-cava.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-chromium.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-code.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-copyq.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-cursor.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-discord.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-dunst.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-feh.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-gimp.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-git.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-gnuplot.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-grc.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-gtk.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-htop.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-i3.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-kde.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-ksnip.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-less.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-ly.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-mise.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-monitoring.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-mpd.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-mpv.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-musikcube.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-nano.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-nativefier.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-ncmpcpp.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-obs-studio.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-pcmanfm.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-picom.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-pulseaudio.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-qjackctl.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-qt5ct.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-ranger.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-screenpipe.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-scripts.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-sgpt.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-speedtest.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-t3code-desktop.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-t3code-server.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-tmux.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-vimium.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-whatrust.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-x11.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-xava.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-xdg.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-zathura.git &
vcsh clone https://sabrehagen@github.com/sabrehagen/dotfiles-zsh.git &

# Wait for dotfiles cloning to finish
wait

# Cache zsh plugins
zsh -c "source $HOME/.zshrc"

# Ignore pcmanfm changes
vcsh dotfiles-pcmanfm ls-files $HOME | \
  xargs -n 1 vcsh dotfiles-pcmanfm update-index --assume-unchanged

# Start an x server for applications that require one to function (e.g. wal)
export DISPLAY=:2
vncserver $DISPLAY \
  -autokill \
  -SecurityTypes none

# Generate wal cache for all wallpapers
find $HOME/.local/share/wallpapers |
  xargs -n 1 -P0 $HOME/.local/bin/wal -e -n -s -t --saturate 0.3 -i 2>/dev/null

# Install vs code wal extension
yarn --cwd /opt/vscode-wal install-extension

# Terminate x server
vncserver -kill $DISPLAY || true
