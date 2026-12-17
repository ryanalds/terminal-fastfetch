fastfetch

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change the frequency the auto-updater is run (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line to set how old an update must be before it's applied, manually or via the auto-updater (in days).
# zstyle ':omz:update' cooldown 10

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# eza com cores/ícones
alias ls='eza --icons'
alias ll='eza -la --icons'
alias la='eza -a --icons'

# >>> Codex installer >>>
export PATH="/home/ryanalds/.local/bin:$PATH"
# <<< Codex installer <<<

alias cdaweb='cd repositorios/cda-web && code .'

gpush() {
  git add . && git commit -m "$1" && git push
}
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion


# Load Angular CLI autocompletion.
source <(ng completion script)

# Codex CLI autocompletion.
eval "$(codex completion zsh)"

# syntax highlighting (deve ser a ÚLTIMA linha do arquivo)
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
export PATH="/opt/sqlcl/bin:$PATH"

# ── Cientista Maluco: cores do texto digitado (zsh-syntax-highlighting) ──
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[command]='fg=#fb7e00,bold'          # comandos (cd, ls, git)
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#fb7e00,bold'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#fb7e00,bold'
ZSH_HIGHLIGHT_STYLES[function]='fg=#fb7e00,bold'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=#fb7e00,italic'     # sudo, exec
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#ffcc3f,bold'    # if, for, do
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#e8572a,bold,underline'  # comando inexistente
ZSH_HIGHLIGHT_STYLES[path]='fg=#79b4b0,underline'        # caminhos
ZSH_HIGHLIGHT_STYLES[path_prefix]='fg=#5f9a9e,underline'
ZSH_HIGHLIGHT_STYLES[globbing]='fg=#ffcc3f'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#ffcc3f'  # -l
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#ffcc3f'  # --help
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#9fc089'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#9fc089'
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=#9fc089'
ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='fg=#c7926b'
ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]='fg=#c7926b'
ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=#79b4b0,bold' # ; && |
ZSH_HIGHLIGHT_STYLES[redirection]='fg=#79b4b0,bold'      # > <
ZSH_HIGHLIGHT_STYLES[comment]='fg=#4d6866,italic'
ZSH_HIGHLIGHT_STYLES[default]='fg=#d1dfd2'               # argumentos comuns

# Desligar o PC (systemctl não pede senha para o usuário logado localmente)
alias oss="systemctl poweroff"
