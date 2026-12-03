# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

source /usr/share/cachyos-zsh-config/cachyos-config.zsh

# === UltraFocus aliases ===
alias update="sudo pacman -Syu --needed"
alias clean-cache="paru -Sc --noconfirm && sudo paccache -r"
alias mpv="mpv --hwdec=vaapi --vo=gpu --gpu-context=wayland"
alias anime="ani-cli"
alias cinema="cinebox"   # ganti jika nama perintah Cinemabox berbeda
alias dotfiles='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'

# === UltraFocus aliases ===
alias update="sudo pacman -Syu --needed"
alias clean-cache="paru -Sc --noconfirm && sudo paccache -r"
alias mpv="mpv --hwdec=vaapi --vo=gpu --gpu-context=wayland"
alias anime="ani-cli"
alias cinema="cinebox"   # ganti jika nama perintah Cinemabox berbeda
alias dotfiles='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'

export ANI_CLI_PLAYER=mpv

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
export ANI_CLI_PLAYER=mpv
export ANI_CLI_PLAYER=mpv


# --- Alias UltraFocus ---

# Navigasi cepat
alias ..='cd ..'
alias ...='cd ../..'
alias h='cd ~'
alias dl='cd ~/Downloads'

# Edit file konfigurasi cepat
alias zshconfig='nano ~/.zshrc'
alias hyprconfig='nano ~/.config/hypr/hyprland.conf'

# Cek status sistem (suhu & baterai)
alias temp='sensors'
alias bat='upower -i $(upower -e | grep BAT)'

# Memutar video dengan mpv (hardware acceleration)
alias play='mpv --hwdec=vaapi'

# Update sistem CachyOS (sekali jalan)
alias update='sudo pacman -Syu && paru -Sua'

export PATH=$PATH:/home/pandu/.spicetify
export PATH="$HOME/.spicetify:$PATH"
export PATH="$HOME/.local/bin:$PATH"
