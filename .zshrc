# Completado
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
setopt auto_menu menu_complete complete_in_word always_to_end

# Navegación: escribir el directorio y pulsar Enter entra sin escribir cd
setopt autocd

# Historial persistente: alimenta las sugerencias mientras escribes
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt share_history hist_ignore_dups hist_ignore_space

# Sugerencias al escribir (historial y nombres de archivos/directorios)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=244'
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# Plugins
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Flecha arriba: selector minimalista del historial (panel centrado)
_hist_pick() {
    emulate -L zsh
    local picker="$HOME/.config/zsh/history-picker.py"
    [[ -r $picker ]] || return 1

    local -a hist
    local -aU uniq
    hist=("${(@f)$(fc -ln -2000)}")
    local i
    for (( i=${#hist}; i>=1; i-- )); do
        [[ -n ${hist[i]} ]] && uniq+=("${hist[i]}")
    done
    (( ${#uniq} )) || return 1

    local selected
    zle -I
    selected=$(printf '%s\n' "${uniq[@]}" | python3 "$picker" "$LBUFFER") || { zle reset-prompt; return 1; }
    BUFFER="$selected"
    CURSOR=${#BUFFER}
    zle reset-prompt
}
zle -N _hist_pick
bindkey '^[[A' _hist_pick
bindkey '^[OA' _hist_pick

# Ctrl+R: búsqueda difusa del historial (mismo picker)
_hist_pick_ctrl_r() {
    emulate -L zsh
    local picker="$HOME/.config/zsh/history-picker.py"
    [[ -r $picker ]] || return 1

    local -a hist
    local -aU uniq
    hist=("${(@f)$(fc -ln -2000)}")
    local i
    for (( i=${#hist}; i>=1; i-- )); do
        [[ -n ${hist[i]} ]] && uniq+=("${hist[i]}")
    done
    (( ${#uniq} )) || return 1

    local query=$RBUFFER
    local selected
    zle -I
    selected=$(printf '%s\n' "${uniq[@]}" | python3 "$picker" "$query") || { zle reset-prompt; return 1; }
    if [[ -n $selected ]]; then
        local -a words
        words=("${(s.:.)selected}")
        local old_cursor=$CURSOR
        CURSOR=$#BUFFER
        BUFFER="${BUFFER}${selected}"
        CURSOR=$(( old_cursor + ${#selected} ))
    fi
    zle reset-prompt
}
zle -N _hist_pick_ctrl_r
bindkey '^R' _hist_pick_ctrl_r

# Aliases
alias ff='fastfetch'
alias ls='ls --color=auto --group-directories-first'

# Tamaño legible para ll
_ll_human() {
    local bytes=$1
    if (( bytes < 1024 )); then
        printf '%dB' "$bytes"
    elif (( bytes < 1048576 )); then
        printf '%d.%dK' $(( bytes / 1024 )) $(( (bytes % 1024) * 10 / 1024 ))
    elif (( bytes < 1073741824 )); then
        printf '%d.%dM' $(( bytes / 1048576 )) $(( (bytes % 1048576) * 10 / 1048576 ))
    else
        printf '%d.%dG' $(( bytes / 1073741824 )) $(( (bytes % 1073741824) * 10 / 1073741824 ))
    fi
}

# Elige icono y color según el tipo/extension del archivo
_ll_pick() {
    local path=$1 lower=$2
    if [[ -L $path ]]; then
        icon=''; color=$'\e[1;36m'
    elif [[ -d $path ]]; then
        icon=''; color=$'\e[1;34m'
    else
        case "$lower" in
            *.pdf)
                icon=''; color=$'\e[1;31m' ;;
            *.jpg|*.jpeg|*.png|*.gif|*.bmp|*.webp|*.svg|*.ico|*.tiff|*.psd|*.xcf)
                icon=''; color=$'\e[1;35m' ;;
            *.mp3|*.flac|*.wav|*.ogg|*.oga|*.m4a|*.opus|*.mid|*.midi)
                icon=''; color=$'\e[1;36m' ;;
            *.mp4|*.mkv|*.avi|*.mov|*.webm|*.flv|*.wmv|*.m4v|*.mpg|*.mpeg)
                icon=''; color=$'\e[1;35m' ;;
            *.zip|*.tar|*.gz|*.tgz|*.bz2|*.tbz2|*.xz|*.txz|*.zst|*.7z|*.rar|*.lz4|*.deb|*.rpm|*.xbps|*.iso)
                icon=''; color=$'\e[1;31m' ;;
            *.html|*.htm)
                icon=''; color=$'\e[1;33m' ;;
            *.css|*.scss|*.sass|*.less)
                icon=''; color=$'\e[1;34m' ;;
            *.js|*.mjs|*.cjs|*.jsx|*.ts|*.tsx|*.json|*.jsonc|*.vue|*.svelte)
                icon=''; color=$'\e[1;32m' ;;
            *.py|*.pyw|*.pyi)
                icon=''; color=$'\e[1;33m' ;;
            *.php)
                icon=''; color=$'\e[1;35m' ;;
            *.go)
                icon=''; color=$'\e[1;36m' ;;
            *.rs)
                icon=''; color=$'\e[1;31m' ;;
            *.java|*.jar|*.class)
                icon=''; color=$'\e[1;31m' ;;
            *.c|*.cc|*.cpp|*.cxx|*.h|*.hh|*.hpp|*.hxx)
                icon=''; color=$'\e[1;34m' ;;
            *.sh|*.bash|*.zsh|*.fish|*.ksh)
                icon=''; color=$'\e[1;32m' ;;
            *.md|*.markdown|*.mkd)
                icon=''; color=$'\e[1;36m' ;;
            *.txt|*.log|*.rst|*.nfo)
                icon=''; color=$'\e[0;37m' ;;
            *.conf|*.cfg|*.ini|*.toml|*.yaml|*.yml|*.xml|*.env|.bashrc|.zshrc|.profile|.bash_profile|.zprofile|.zlogin|.xprofile|.gitconfig|.gitignore|.Xresources|.xinitrc)
                icon=''; color=$'\e[0;36m' ;;
            *.ttf|*.otf|*.woff|*.woff2)
                icon=''; color=$'\e[1;35m' ;;
            *.img|*.raw|*.vmdk|*.qcow2)
                icon=''; color=$'\e[1;33m' ;;
            *.lock)
                icon=''; color=$'\e[1;33m' ;;
            *)
                if [[ -x $path ]]; then
                    icon=''; color=$'\e[1;32m'
                else
                    icon=''; color=$'\e[0;37m'
                fi ;;
        esac
    fi
}

# ll: listado detallado con iconos Nerd Font, colores clásicos
ll() {
    emulate -L zsh
    setopt localoptions null_glob
    zmodload zsh/stat 2>/dev/null
    zmodload zsh/datetime 2>/dev/null

    local -a targets
    local arg
    for arg in "$@"; do
        [[ $arg == -* ]] && continue
        targets+=("$arg")
    done
    (( ${#targets} )) || targets=(.)

    local reset=$'\e[0m'
    local dim=$'\e[0;90m'
    local cyan=$'\e[0;36m'
    local yellow=$'\e[0;33m'

    local target multiple=0
    (( ${#targets} > 1 )) && multiple=1

    for target in "${targets[@]}"; do
        if [[ ! -e $target && ! -L $target ]]; then
            printf '%s: no existe\n' "$target"
            continue
        fi
        if (( multiple )) && [[ -d $target ]]; then
            printf '\n%s%s:%s\n' $'\e[1;34m' "$target" "$reset"
        fi

        local -a entries dirs others
        if [[ -d $target ]]; then
            entries=("$target"/*(DN))
        else
            entries=("$target")
        fi

        local f
        for f in "${entries[@]}"; do
            if [[ -d $f && ! -L $f ]]; then
                dirs+=("$f")
            else
                others+=("$f")
            fi
        done
        dirs=(${(o)dirs})
        others=(${(o)others})
        entries=("${dirs[@]}" "${others[@]}")

        local -A st nums
        local mode owner size date name lower link icon color
        for f in "${entries[@]}"; do
            zstat -L -s -H st -- "$f" 2>/dev/null || continue
            zstat -L -H nums -- "$f" 2>/dev/null
            mode=${st[mode]}
            owner=${st[uid]}
            size=$(_ll_human ${st[size]})
            link=${st[link]}
            strftime -s date '%d %b %H:%M' $nums[mtime]
            name=${f:t}
            lower=${(L)name}
            icon=''
            color=''
            _ll_pick "$f" "$lower"

            printf '%s%-10s%s  %s%-10s%s  %s%6s%s  %s%s%s  %s%s %s%s' \
                "$dim" "$mode" "$reset" \
                "$cyan" "$owner" "$reset" \
                "$yellow" "$size" "$reset" \
                "$dim" "$date" "$reset" \
                "$color" "$icon" "$name" "$reset"
            if [[ -n $link ]]; then
                printf ' %s-> %s%s' "$dim" "$link" "$reset"
            fi
            printf '\n'
        done
    done
}

# Prompt
eval "$(starship init zsh)"

# opencode
export PATH=/home/hguerrero/.opencode/bin:$PATH

# Funciones adicionales
reload() {
    emulate -L zsh
    source ~/.zshrc && echo "✓ .zshrc recargado"
}

mkcd() {
    emulate -L zsh
    [[ -n $1 ]] || { print "Uso: mkcd <directorio>"; return 1; }
    mkdir -p "$1" && cd "$1"
}

extract() {
    emulate -L zsh
    local file="$1"
    [[ -f $file ]] || { print "Archivo no encontrado: $file"; return 1; }
    case "$file" in
        *.tar.bz2)   tar xjf "$file"    ;;
        *.tar.gz)    tar xzf "$file"    ;;
        *.bz2)       bunzip2 "$file"    ;;
        *.rar)       unrar x "$file"      ;;
        *.gz)        gunzip "$file"     ;;
        *.zip)       unzip "$file"        ;;
        *.Z)         uncompress "$file"   ;;
        *.7z)        7z x "$file"         ;;
        *)           print "Formato de compresión no soportado: $file"; return 1 ;;
    esac
}

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

xbps-up() {
    emulate -L zsh
    sudo xbps-install -Su 2>&1 | tail -5
}
xbps-clean() {
    emulate -L zsh
    sudo xbps-remove -O 2>&1 | tail -5
}
xbps-list-updates() {
    emulate -L zsh
    xbps-query -M 2>&1 | head -20
}

# Wrapper legible para XBPS (Void Linux)
pkg() {
    case "$1" in
        install|i)   shift; sudo xbps-install -S "$@" ;;
        remove|rm)   shift; sudo xbps-remove -R "$@" ;;
        search|s)    shift; xbps-query -Rs "$@" ;;
        update|up)   sudo xbps-install -Su ;;
        clean)       sudo xbps-remove -Oo ;;
        list)        xbps-query -l ;;
        *)
            echo "Usage: pkg {install|remove|search|update|clean|list} [package]"
            ;;
    esac
}
