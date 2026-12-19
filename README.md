# void-linux-hguerrero-setup
Personal configuration for Void Linux - niri, foot, zsh, fastfetch, starship

## Índice
1. [Descripción general](#descripción-general)
2. [Tecnologías utilizadas](#tecnologías-utilizadas)
3. [Estructura del repositorio](#estructura-del-repositorio)
4. [Instalación](#instalación)
   - [Requisitos previos](#requisitos-previos)
   - [Script de instalación](#script-de-instalación)
   - [Pasos manuales](#pasos-manuales)
5. [Configuración detallada](#configuración-detallada)
   - [Zsh](#zsh)
   - [Starship](#starship)
   - [Fastfetch](#fastfetch)
   - [Foot terminal](#foot-terminal)
   - [Historial interactivo](#historial-interactivo)
6. [Aliases y funciones](#aliases-y-funciones)
7. [Solución de problemas](#solución-de-problemas)

## Descripción general
Este repositorio contiene la configuración personalizada para Void Linux, incluyendo:
- **Zsh** con autocompletado, historial persistente, sugerencias y selector de historial
- **Starship** prompt minimalista
- **Fastfetch** con logo pixel-art monocamino tipo heads-up display
- **Foot** terminal con tema Noctalia
- **Nerd Font** JetBrainsMono

## Tecnologías utilizadas
- **Void Linux** - distribución rolling release
- **xbps** - gestor de paquetes de Void
- **zsh** - shell 5.9.2 con oh-my-zsh plugins
- **starship** - prompt minimalista y cross-shell
- **fastfetch** - sistema información de sistema (alternativa a neofetch)
- **foot** - terminal para Wayland
- **JetBrainsMono Nerd Font** - fuente con iconos Nerd Font
- **zsh/complist** - menú de selección para completado
- **python3** - selector de historial difuso

## Estructura del repositorio
```
void-linux-hguerrero-setup/
├── .zshrc                  - Configuración de zsh
├── .config/
│   ├── fastfetch/
│   │   ├── config.jsonc    - Configuración de fastfetch
│   │   └── neko-logo.txt   - Logo pixel-art monocamino
│   ├── starship/
│   │   └── starship.toml   - Configuración de Starship
│   └── foot/
│       ├── foot.ini        - Configuración de foot
│       └── themes/
│           └── noctalia    - Tema Noctalia (foot)
├── install.sh              - Script de instalación automatizada
└── README.md               - Este archivo
```

## Instalación

### Requisitos previos
- Void Linux instalado
- Conexión a internet
- Permisos de sudo (para instalación de paquetes)

### Script de instalación
1. Clonar el repositorio:
```bash
git clone https://github.com/hguerrero-dev/void-linux-hguerrero-setup.git
cd void-linux-hguerrero-setup
```

2. Ejecutar el instalador:
```bash
chmod +x install.sh
./install.sh
```

El script configurará automáticamente:
- Zsh con todos los plugins y configuraciones
- Starship prompt
- Fastfetch con logo personalizado
- Foot terminal con tema Noctalia
- Historial interactivo difuso
- Aliases y funciones útiles

### Pasos manuales (si es necesario)
Algunos pasos pueden requerir interacción del usuario:
- Cambiar shell predeterminado con `chsh -s /usr/bin/zsh`
- Instalar Nerd Font si no está disponible en los repositorios
- Configurar foot terminal como predeterminado

## Configuración detallada

### Zsh
La configuración de zsh incluye:
- `compinit` y completado con menú seleccionable
- `autocd` - entrar al directorio escribiéndolo
- `HISTFILE` persistente con `share_history`
- `ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE` para sugerencias
- Dos widgets de flecha arriba:
  - `_hist_pick`: selector minimalista en panel centrado con filtros difusos
  - `_hist_pick_ctrl_r`: búsqueda Ctrl+R con el mismo picker
- `list-colors` con resaltado en cian Noctalia (no barra blanca)
- Plugins: `zsh-autosuggestions`, `zsh-syntax-highlighting`
- Aliases: `ff` (fastfetch), `ll` (listado con iconos)

### Starship
Configuración moderna y minimalista:
- Mostrar usuario en ciano brillante
- Mostrar directorio con ícono de carpeta
- Mostrar rama de git con ícono
- Símbolos de éxito/fallo en el prompt
- `add_newline = true` para nueva línea después del prompt

### Fastfetch
- Logo tipo heads-up display: cabeza de gato pixel-art monocamino
- 32×27 píxeles, 14 líneas, paleta cian/azul/blanco/gris
- Módulos: OS, Kernel, Paquetes, Shell, WM, Terminal, Fuente
- Hardware: CPU, GPU, Memory, Swap
- Display: 1920x1080, IP local/ pública, Git, Colors

### Foot terminal
- Tema Noctalia con fondo `#0a1126` y foreground `#e1e7f5`
- Colores ANSI: cian `#99b6f2`, azul `#5581d9`
- Fuente: JetBrainsMono Nerd Font 11pt
- Bindings: scrollback PageUp/PageDown, clipboard Ctrl+Shift+C/V
- Cursor: estilo beam, sin parpadeo

### Historial interactivo
- **Picker difuso**: al pulsar flecha arriba, muestra hasta 8 comandos filtrados por escritura parcial
- **Ctrl+R**: búsqueda incremental difusa en el mismo picker
- **Marcador**: `▍` cian indica la selección actual
- **Navegación**: flechas arriba/abajo, PageUp/PageDown
- **Selección**: Enter inserta, Esc o Ctrl-C cancela preservando el buffer
- **Filtrado**: coincide por substring, inicio de palabra, boundares de palabra

## Aliases y funciones

### Aliases principales
- `ff` - Ejecuta fastfetch con configuración personalizada
- `ls` - Listado con colores y agrupar directorios

### Funciones zsh
- `ll` - Listado detallado con iconos Nerd Font y colores Noctalia
- `_ll_human` - Formato legible de tamaño (B, K, M, G)
- `_ll_pick` - Asigna iconos y colores por extensión de archivo
- `reload` - Recargar .zshrc
- `mkcd` - Crear directorio y entrar en él
- `extract` - Descomprimir archivos .tar, .zip, .7z, etc.
- `..`, `...`, `....` - Navegar directorios padres
- `xbps-up`, `xbps-clean`, `xbps-list-updates` - Helpers para Void Linux

## Solución de problemas

### Cambiar shell a zsh
Si `chsh -s /usr/bin/zsh` pide contraseña, ingrese la contraseña de su usuario. Esto solo necesita hacerse una vez.

### Fonts Nerd
Si los íconos no aparecen correctamente, asegúrese de tener instalado `jetbrainsmono-nerd-font` vía xbps:
```bash
sudo xbps-install -y jetbrainsmono-nerd-font
```

### Fastfetch no muestra el logo
Verifique que `~/.config/fastfetch/neko-logo.txt` existe y tiene el formato correcto (líneasbeginning with ANSI color code).

### Terminal foot no carga el tema
Asegúrese de que `~/.config/foot/themes/noctalia` existe y que `foot -C` usa el archivo correcto.

### Historial no filtra correctamente
Asegúrese de haber ejecutado `fc -ln -2000` para cargar el historial, y que los comandos tienen contenido (no están vacíos).
</README>