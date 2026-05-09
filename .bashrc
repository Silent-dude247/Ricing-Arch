# Exit if not interactive
[[ $- != *i* ]] && return

# ---------- STARTUP ----------

fastfetch

# ---------- MODERN CLI ----------

alias ls='eza --icons --group-directories-first'
alias ll='eza -lah --icons --git --group-directories-first'
alias tree='eza --tree --icons'
alias cat='bat'
alias grep='grep --color=auto'

# Smart cd
if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init bash)"
fi

# ---------- SYSTEM ----------

alias up='paru -Syu'
alias rb='reboot'
alias sd='systemctl poweroff'
alias suspend='systemctl suspend'
alias reload='source ~/.bashrc'

# ---------- CLEAN ----------

alias clean='
    sudo paccache -rk1

    paru -Sc --noconfirm

    orphans=$(pacman -Qtdq 2>/dev/null)

    if [ -n "$orphans" ]; then
        sudo pacman -Rns $orphans --noconfirm
    fi

    rm -rf ~/.cache/*
    rm -rf ~/.cache/paru/*
    rm -rf ~/.cargo/registry ~/.cargo/git 2>/dev/null

    sudo journalctl --vacuum-size=100M

    sync

    echo "Arch cleaned successfully"
'
# ---------- TERMINAL ----------

alias fm='yazi'
alias ff='fastfetch'
alias cpu='btop'
alias ram='free -h'
alias big='dust ~'

# ---------- PACKAGES ----------

alias findpkg='paru -Ss'
alias install='paru -S'
alias uninstall='sudo pacman -Rns'
alias orphans='pacman -Qtdq'

# ---------- CONFIG PATHS ----------
export home="$HOME"
export config="$HOME/.config"
export downloads="$HOME/Downloads"
export desktop="$HOME/Desktop"
export documents="$HOME/Documents"
export pictures="$HOME/Pictures"
export videos="$HOME/Videos"
export music="$HOME/Music"

export bashrc="$HOME/.bashrc"
export niri="$HOME/.config/niri"
export kitty="$HOME/.config/kitty"
export noc="$HOME/.config/noctalia"
export ff="$HOME/.config/fastfetch"

alias niri-conf='nano ~/.config/niri/config.kdl'
alias bash-conf='nano ~/.bashrc'
alias zsh-conf='nano ~/.zshrc'
alias kitty-conf='nano ~/.config/kitty/kitty.conf'
alias noc-conf='nano ~/.config/noctalia/settings.json'
alias ff-conf='nano ~/.config/fastfetch/config.jsonc'
alias fuz-conf='nano ~/.config/fuzzel/fuzzel.ini'
alias font='nwg-look'

# ---------- NETWORK ----------

alias myip='curl -s ifconfig.me'
alias wifi='nmtui'
alias ports='ss -tulpn'

# ---------- STORAGE ----------

alias disk='lsblk -f'
alias usage='df -h'
alias size='compsize -x'

# ---------- HELP ----------

help() {
    echo ""
    echo "================ ARCH TOOLKIT ================"
    echo ""

    echo "SYSTEM"
    echo " up             -> update system"
    echo " clean          -> clean cache/orphans/logs"
    echo " rb             -> reboot"
    echo " sd             -> shutdown"
    echo " suspend        -> suspend system"
    echo " reload         -> reload bashrc"
    echo ""

    echo "TERMINAL"
    echo " ff             -> fastfetch"
    echo " fm             -> yazi file manager"
    echo " cpu            -> btop"
    echo " ram            -> memory usage"
    echo " big            -> biggest folders"
    echo ""

    echo "FILES"
    echo " ls             -> modern ls"
    echo " ll             -> detailed ls"
    echo " tree           -> tree view"
    echo " cat            -> bat"
    echo ""

    echo "PACKAGES"
    echo " install        -> install package"
    echo " uninstall      -> remove package"
    echo " findpkg        -> search package"
    echo " orphans        -> orphan packages"
    echo ""

    echo "$ PATH"
echo " home         -> \$HOME"
echo " config       -> ~/.config"
echo " downloads    -> ~/Downloads"
echo " desktop      -> ~/Desktop"
echo " documents    -> ~/Documents"
echo " pictures     -> ~/Pictures"
echo " videos       -> ~/Videos"
echo " music        -> ~/Music"
echo ""
echo " bashrc       -> ~/.bashrc"
echo " niri         -> ~/.config/niri"
echo " kitty        -> ~/.config/kitty"
echo " waybar       -> ~/.config/waybar"
echo " fastfetch    -> ~/.config/fastfetch"
echo ""

    echo "NANO"
    echo " bash-conf      -> nano ~/.bashrc"
    echo " zsh-conf       -> nano ~/.zshrc"
    echo " niri-conf      -> nano ~/.config/niri/config.kdl"
    echo " kitty-conf     -> nano ~/.config/kitty/kitty.conf"
    echo " noc-conf       -> nano ~/.config/noctalia/settings.json"
    echo " ff-conf        -> nano ~/.config/fastfetch/config.jsonc"
    echo ""

    echo " font           -> nwg-look"
    echo ""    

    echo "NETWORK"
    echo " myip           -> public IP"
    echo " wifi           -> nmtui"
    echo " ports          -> open ports"
    echo ""

    echo "STORAGE"
    echo " disk           -> disks"
    echo " usage          -> storage usage"
    echo "size            -> file/folder"
    echo ""

    echo "================================================"
    echo ""
}




# --------- CUSTOMIZATION ----------

G1='\[\e[48;5;236m\]\[\e[97m\]'
G2='\[\e[48;5;240m\]\[\e[97m\]'
G3='\[\e[48;5;235m\]\[\e[97m\]'

A1='\[\e[38;5;236m\]\[\e[48;5;240m\]'
A2='\[\e[38;5;240m\]\[\e[48;5;235m\]'
A3='\[\e[38;5;235m\]\[\e[49m\]'

R='\[\e[0m\]'

shortdir() {
    basename "$PWD" | tr "[:upper:]" "[:lower:]"
}

PS1="\n${G1}  ${A1}${G2} silent ${A2}${G3} \$(shortdir) ${A3}${R}\n${A3}╰─❯ ${R}"




# ---------HIDE ALIAS ----------

alias hide='app(){ mkdir -p ~/.local/share/applications ~/.hidden_apps; cp /usr/share/applications/$1.desktop ~/.local/share/applications/ 2>/dev/null && echo NoDisplay=true >> ~/.local/share/applications/$1.desktop && touch ~/.hidden_apps/$1 && update-desktop-database ~/.local/share/applications && echo Hidden: $1; }; app'

alias unhide='app(){ rm -f ~/.local/share/applications/$1.desktop && update-desktop-database ~/.local/share/applications && echo Unhidden: $1; }; app'

alias unhide_all='rm -f ~/.local/share/applications/*.desktop && update-desktop-database ~/.local/share/applications && echo All apps restored'

alias rehide='for f in ~/.hidden_apps/*; do [ -f "$f" ] || continue; app=$(basename "$f"); cp /usr/share/applications/$app.desktop ~/.local/share/applications/ 2>/dev/null; echo NoDisplay=true >> ~/.local/share/applications/$app.desktop; done && update-desktop-database ~/.local/share/applications && echo Previous hidden apps restored'


# --------YOUTUBE DOWNLOADING PATH  ------------


# --- YT-DLP POWER CONFIG ---
YT_DIR="/home/silent/Shared/Snow Shared/YT"
YT_OPTS="-i --write-subs --all-subs --embed-subs --embed-metadata --embed-thumbnail --merge-output-format mkv"

# 1. Best Quality (Saves to .../YT/)
yt() { yt-dlp $YT_OPTS -P "$YT_DIR" "$1"; }

# 2. Mix Downloader (Saves to .../YT/)
yt-mix() { yt-dlp $YT_OPTS --cookies-from-browser firefox --playlist-end 25 -P "$YT_DIR" "$1"; }

# 3. MP3 ONLY (Saves to .../YT/mp3/)
yt-mp3() { yt-dlp -x --audio-format mp3 --embed-thumbnail --embed-metadata -P "$YT_DIR/MP3" "$1"; }

# 4. Specific Qualities (Saves to .../YT/)
yt-4() { yt-dlp $YT_OPTS -f "bv[height<=480]+ba/b[height<=480]" -P "$YT_DIR" "$1"; }
yt-7() { yt-dlp $YT_OPTS -f "bv[height<=720]+ba/b[height<=720]" -P "$YT_DIR" "$1"; }
yt-hd() { yt-dlp $YT_OPTS -f "bv[height<=1080]+ba/b[height<=1080]" -P "$YT_DIR" "$1"; }
