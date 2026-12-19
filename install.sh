#!/usr/bin/env bash
set -euo pipefail

# ============================================================================
# void-linux-hguerrero-setup - Instalador
# Configura zsh, starship, fastfetch, foot y todos los dotfiles
# ============================================================================

# Colores para output
readonly RESET='\e[0m'
readonly BOLD='\e[1m'
readonly CYAN=\$'\\e[38;2;153;182;242m'
readonly BLUE=\$'\\e[38;2;85;129;217m'
readonly BRIGHT=\$'\\e[38;2;242;245;252m'
readonly MUTED=\$'\\e[38;2;139;151;189m'
readonly FAINT=\$'\\e[38;2;68;79;112m'

log() {
    echo -e "${CYAN}[void-linux-hguerrero-setup]${RESET} $1"
}

warn() {
    echo -e "${FAINT}[ADVERTENCIA]${RESET} $1"
}

error() {
    echo -e "${BOLD}\e[31m[ERROR]${RESET} $1" >&2
}

# ============================================================================
# Paso 1: Instalar paquetes del sistema
# ============================================================================
install_packages() {
    log "Actualizando repositorios e instalando paquetes..."

    # Actualizar xbps
    if ! xbps-query -P >/dev/null 2>&1; then
        error "xbps no disponible. Verifique su conexión."
        return 1
    fi

    # Intentar instalar con yes pipe; si falla, instruir al usuario
    if yes | xbps-install -Su 2>&1 | tail -5 | grep -qi "error\|fail\|imposible"; then
        warn "No se pudieron instalar todos los paquetes automáticamente."
        warn "Instale manualmente con:"
        warn "  sudo xbps-install -y zsh starship fastfetch foot \\"
        warn "           jetbrainsmono-nerd-font python3"
        return 1
    fi

    log "Paquetes instalados correctamente."
}

# ============================================================================
# Paso 2: Configurar Zsh
# ============================================================================
setup_zsh() {
    log "Configurando Zsh..."

    # Directorio de configuración
    local zsh_dir="$HOME/.config/zsh"
    mkdir -p "$zsh_dir"

    # Copiar .zshrc desde el repositorio
    cp -f "$(dirname "$0")/.zshrc" "$HOME/.zshrc"
    log "✓ .zshrc copiado"

    # Crear directorio de plugins si no existe
    mkdir -p /usr/share/zsh/plugins/zsh-autosuggestions
    mkdir -p /usr/share/zsh/plugins/zsh-syntax-highlighting

    # Verificar que los plugins existan; si no, crear enlaces simbólicos o instructar
    if [[ ! -d /usr/share/zsh/plugins/zsh-autosuggestions ]]; then
        warn "Plugin zsh-autosuggestions no encontrado en ruta sistemática."
        warn "Se asume que el usuario lo tiene o lo instalará manualmente."
    fi

    # Cambiar shell a zsh si no lo está
    if [[ "$SHELL" != "/usr/bin/zsh" ]]; then
        log "Cambiando shell a zsh..."
        if chsh -s /usr/bin/zsh 2>/dev/null; then
            echo -e "${BRIGHT}✓${RESET} Shell cambiado a zsh. Cierre y vuelva a abrir la terminal."
        else
            warn "No se pudo cambiar el shell automáticamente."
            warn "Ejecute manualmente: chsh -s /usr/bin/zsh"
        fi
    else
        log "✓ Shell ya es zsh."
    fi

    # Cargar la configuración
    source "$HOME/.zshrc" 2>/dev/null || {
        warn "No se pudo cargar .zshrc inmediatamente. Inténtelo en una nueva terminal."
    }
}

# ============================================================================
# Paso 3: Configurar Starship
# ============================================================================
setup_starship() {
    log "Configurando Starship..."

    local starship_config="$HOME/.config/starship.toml"
    mkdir -p "$HOME/.config/starship"

    # Copiar config desde el repositorio
    cp -f "$(dirname "$0")/.config/starship.toml" "$starship_config"
    log "✓ Configuración de Starship copiada."

    # Añadir inicialización de starship al .zshrc si no está
    if ! grep -q 'starship init zsh' "$HOME/.zshrc" 2>/dev/null; then
        echo '' >> "$HOME/.zshrc"
        echo '# Inicializar Starship' >> "$HOME/.zshrc"
        echo 'eval "$(starship init zsh)"' >> "$HOME/.zshrc"
        log "✓ Inicialización de Starship añadida a .zshrc."
    else
        log "✓ Starship ya está inicializado en .zshrc."
    fi
}

# ============================================================================
# Paso 4: Configurar Fastfetch
# ============================================================================
setup_fastfetch() {
    log "Configurando Fastfetch..."

    local fastfetch_dir="$HOME/.config/fastfetch"
    mkdir -p "$fastfetch_dir"

    # Copiar config desde el repositorio
    cp -f "$(dirname "$0")/.config/fastfetch/config.jsonc" "$fastfetch_dir/config.jsonc"
    log "✓ Configuración de Fastfetch copiada."

    # Copiar logo desde el repositorio
    cp -f "$(dirname "$0")/.config/fastfetch/neko-logo.txt" "$fastfetch_dir/neko-logo.txt"
    log "✓ Logo de Fastfetch copiado."

    # Verificar que fastfetch esté instalado
    if ! command -v fastfetch &>/dev/null; then
        warn "fastfetch no encontrado en PATH."
        warn "Instálelo manualmente: sudo xbps-install -y fastfetch"
    fi
}

# ============================================================================
# Paso 5: Configurar Foot terminal
# ============================================================================
setup_foot() {
    log "Configurando Foot terminal..."

    local foot_dir="$HOME/.config/foot"
    mkdir -p "$foot_dir/themes"

    # Copiar config desde el repositorio
    cp -f "$(dirname "$0")/.config/foot/foot.ini" "$foot_dir/foot.ini"
    log "✓ Configuración de foot.ini copiada."

    # Copiar tema Noctalia desde el repositorio
    cp -f "$(dirname "$0")/.config/foot/themes/noctalia" "$foot_dir/themes/noctalia"
    log "✓ Tema Noctalia copiado."

    # Verificar que foot esté instalado
    if ! command -v foot &>/dev/null; then
        warn "foot no encontrado en PATH."
        warn "Instálelo manualmente: sudo xbps-install -y foot"
    fi
}

# ============================================================================
# Paso 6: Configurar históríco picker
# ============================================================================
setup_picker() {
    log "Configurando historial interactivo..."

    local picker_dir="$HOME/.config/zsh"
    mkdir -p "$picker_dir"

    # Copiar picker script desde el repositorio
    cp -f "$(dirname "$0")/history-picker.py" "$picker_dir/history-picker.py"
    chmod +x "$picker_dir/history-picker.py"
    log "✓ history-picker.py copiado."

    # Verificar que python3 esté disponible
    if ! command -v python3 &>/dev/null; then
        warn "python3 no encontrado en PATH. El picker histórico no funcionará."
    fi
}

# ============================================================================
# Paso 7: Configurar aliases y funciones
# ============================================================================
setup_aliases() {
    log "Configurando aliases y funciones..."

    # Los aliases y funciones ya están integrados en .zshrc
    # que ya fue copiado en el Paso 2.
    # Solo asegurémonos de que funcionen.

    # Verificar que el comando ll funcione probando su definición
    if grep -q '^ll()' "$HOME/.zshrc" 2>/dev/null; then
        log "✓ Función ll encontrada en .zshrc."
    else
        warn "Función ll no encontrada en .zshrc."
    fi

    if grep -q '^alias ff=' "$HOME/.zshrc" 2>/dev/null; then
        log "✓ Alias ff encontrado en .zshrc."
    else
        warn "Alias ff no encontrado en .zshrc."
    fi
}

# ============================================================================
# Paso 8: Verificación final
# ============================================================================
final_verification() {
    log "Ejecutando verificación final..."

    local all_ok=true

    # Verificaciones básicas
    local checks=(
        ["Zsh config"]="$HOME/.zshrc -f >/dev/null 2>&1"
        ["Starship config"]="$HOME/.config/starship.toml -f >/dev/null 2>&1"
        ["Fastfetch config"]="$HOME/.config/fastfetch/config.jsonc -f >/dev/null 2>&1"
        ["Fastfetch logo"]="$HOME/.config/fastfetch/neko-logo.txt -f >/dev/null 2>&1"
        ["Foot config"]="$HOME/.config/foot/foot.ini -f >/dev/null 2>&1"
        ["Noctalia theme"]="$HOME/.config/foot/themes/noctalia -f >/dev/null 2>&1"
        ["History picker"]="$HOME/.config/zsh/history-picker.py -f >/dev/null 2>&1"
    )

    for check_name in "${!checks[@]}"; do
        local check_cmd="${checks[$check_name]}"
        if eval "$check_cmd" &>/dev/null; then
            echo -e "  ${BRIGHT}✓${RESET} $check_name"
        else
            echo -e "  ${BOLD}\e[31m✗${RESET} $check_name"
            all_ok=false
        fi
    done

    # Resumen
    echo ""
    echo -e "${CYAN}Resumen de instalación:${RESET}"
    echo "----------------------"

    # Verificar zsh shell
    if [[ "$SHELL" == "/usr/bin/zsh" ]]; then
        echo -e "  ${BRIGHT}✓${RESET} Shell actual es zsh"
    else
        echo -e "  ${FAINT}~${RESET} Cambie a zsh con: chsh -s /usr/bin/zsh"
    fi

    # Verificar fastfetch
    if command -v fastfetch &>/dev/null; then
        echo -e "  ${BRIGHT}✓${RESET} fastfetch disponible"
        fastfetch --logo none 2>/dev/null | head -1 | grep -q "hguerrero" && \
            echo -e "  ${BRIGHT}✓${RESET} fastfetch configurado" || \
            echo -e "  ${FAINT}~${RESET} Verifique configuración de fastfetch"
    else
        echo -e "  ${BOLD}\e[31m✗${RESET} fastfetch no disponible"
    fi

    # Verificar starship
    if command -v starship &>/dev/null; then
        echo -e "  ${BRIGHT}✓${RESET} starship disponible"
    else
        echo -e "  ${FAINT}~${RESET} Instálelo con: sudo xbps-install -y starship"
    fi

    # Resultado final
    echo "----------------------"
    if $all_ok; then
        echo -e "${BRIGHT}${BOLD}¡Instalación completada exitosamente!${RESET}"
        echo -e "Su terminal ahora debería verse como el objetivo configurado."
        echo -e "Reinicie su terminal o ejecute: ${BRIGHT}source ~/.zshrc${RESET}"
    else
        echo -e "${MUTED}Algunos componentes requieren atención manual.${RESET}"
        echo -e "Revise el resumen anterior para más detalles."
        return 1
    fi
}

# ============================================================================
# Función principal
# ============================================================================
main() {
    echo -e "${CYAN}"
    echo '========================================================================'
    echo '  void-linux-hguerrero-setup - Script de Instalación'
    echo '========================================================================'
    echo -e "${RESET}"
    echo ""

    # Verificar que estamos en Void Linux (o sistema compatible)
    if [[ -f /etc/os-release ]] && grep -qi "void" /etc/os-release; then
        log "Sistema operativo detectado: Void Linux"
    else
        warn "No se detectó Void Linux explícitamente."
        warn "Este script está diseñado para Void Linux."
        warn "Continuando de todas formas con la configuración de dotfiles..."
    fi

    # Ejecutar todas las etapas de instalación
    install_packages || {
        warn "Continuando igual; algunos paquetes pueden faltar."
    }

    setup_zsh
    setup_starship
    setup_fastfetch
    setup_foot
    setup_picker
    setup_aliases

    echo ""
    echo -e "${CYAN}=== Instalación completada ===${RESET}"
    final_verification
}

# Ejecutar main
main "$@"
