# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

source /usr/share/cachyos-zsh-config/cachyos-config.zsh

# ==========================================
# ENVIRONMENT VARIABLES
# ==========================================
export ANI_CLI_PLAYER=mpv

# PATH (Spicetify & Local Bin)
export PATH="$HOME/.spicetify:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# ==========================================
# ULTRAFOCUS ALIASES
# ==========================================

# --- Sistem & Package Management ---
alias update="sudo pacman -Syu --needed && paru -Sua"
alias clean-cache="paru -Sc --noconfirm && sudo paccache -r"
alias save-dots='dotfiles add -u && dotfiles commit -m "Auto-update dotfiles" && dotfiles push origin main'

# --- Media & Entertainment ---
alias spotify="spotify-launcher"
alias mpv="mpv --hwdec=vaapi --vo=gpu --gpu-context=wayland"
alias play="mpv --hwdec=vaapi"
alias anime="ani-cli"
alias cinema="cinebox"

# --- Navigasi Cepat ---
alias ..="cd .."
alias ...="cd ../.."
alias h="cd ~"
alias dl="cd ~/Downloads"

# --- Konfigurasi & Monitoring ---
alias dotfiles='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
alias zshconfig="nano ~/.zshrc"
alias hyprconfig="nano ~/.config/hypr/hyprland.conf" # Catatan: Karena setup CachyOS-mu pakai Lua, mungkin lebih baik diarahkan ke binds.lua
alias temp="sensors"
alias bat="upower -i $(upower -e | grep BAT)"

# ==========================================
# PROMPT CUSTOMIZATION
# ==========================================
# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
