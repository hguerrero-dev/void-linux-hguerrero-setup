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
7. [Lo que se ha arreglado/implementado](#lo-que-se-ha-arreglado-implementado)
8. [Diagramas del sistema](#diagramas-del-sistema)
9. [Solución de problemas](#solución-de-problemas)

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
- **zsh** - shell 5.9.2 con plugins integrados
- **starship** - prompt minimalista y cross-shell
- **fastfetch** - sistema información de sistema (alternativa a neofetch)
- **foot** - terminal para Wayland
- **JetBrainsMono Nerd Font** - fuente con iconos Nerd Font
- **zsh/complist** - menú de selección para completado
- **python3** - selector de historial difuso

## Estructura del repositorio
```
void-linux-hguerrero-setup/
├── .zshrc                  - Configuración completa de zsh
├── .config/
│   ├── fastfetch/
│   │   ├── config.jsonc    - Configuración de fastfetch
│   │   └── neko-logo.txt   - Logo pixel-art monocamino (32×27, cian/azul/blanco/gris)
│   ├── starship/
│   │   └── starship.toml   - Configuración de Starship
│   └── foot/
│       ├── foot.ini        - Configuración de foot
│       └── themes/
│           └── noctalia    - Tema Noctalia (foot) - fondo #0a1126, foreground #e1e7f5
├── install.sh              - Script de instalación automatizada
└── README.md               - Este archivo
```

## Lo que se ha arreglado/implementado

### 1. Logo de fastfetch (pixel-art monocromo plano)
- Reemplazaste `~/.config/fastfetch/neko-logo.txt` por una cabeza de gato de 32×27 píxeles hecha solo con bloques Unicode (`█`, `▀`, `▄`) y espacios.
- Usa solo el cian ANSI (`\x1b[36m`) del tema Noctalia, sin truecolor ni imagen rasterizada.
- Se alinea correctamente con los módulos de `fastfetch` (salida `exit 0`).
- El respaldo del logo anterior sigue en `neko-logo.txt.bak`.

### 2. Historial con flecha arriba (`_hist_pick`)
- Reemplazaste `pick` (que no tenía configuración de color) por un selector inline propio en Python 3 (`~/.config/zsh/history-picker.py`).
- **Características**:
  - Búsqueda difusa mientras escribes (minúsculas, sin acentos, bonus por inicio de palabra).
  - Máximo 8 resultados visibles con contador `n/total`.
  - Navegación con `↑`/`↓`, `PageUp`/`PageDown`.
  - Selección indicada con marcador cian `▍` y texto resaltado; **sin barra blanca de fondo** (`\x1b[7m` out).
  - `Enter` inserta el comando en el prompt; `Esc` o `Ctrl-C` cancela y conserva lo que escribieras.
  - Edición de la consulta con flechas, `Home`/`End`, `Backspace`, `Supr`, `Ctrl-U`, `Ctrl-W`, `Ctrl-K`.
  - Se adapta al tamaño de la terminal y al redimensionar.
- **Ctrl+R**: también usa el mismo picker difuso (`_hist_pick_ctrl_r`).

### 3. Menú Tab sin barra blanca
- Añadiste `zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}" 'ma=38;2;10;17;38;48;2;153;182;242'` para resaltar la opción seleccionada con cian oscuro sobre el fondo Noctalia, en lugar de `\x1b[7m`.

### 4. Alias `ll` con colores Noctalia
- El `ll` ahora usa la paleta completa Noctalia: foreground `#e1e7f5`, cyan `#99b6f2`, azul `#5581d9`, bright `#f2f5fc`, muted `#8b97bd`.
- Los iconos Nerd Font continúan funcionando por extensión de archivo.

### 5. Nuevas funciones y alias
- **`reload`**: recarga `~/.zshrc`.
- **`mkcd`**: crea un directorio y entra en él.
- **`extract`**: descomprime `.tar.bz2`, `.tar.gz`, `.zip`, `.7z`, etc.
- **`..` / `...` / `....`**: accesos rápidos `cd ..`/`cd ../..`/`cd ../../..`.
- **Helpers `xbps`**: `xbps-up`, `xbps-clean`, `xbps-list-updates` (requiere contraseña sudo).

### 6. Verificación
- `zsh -n ~/.zshrc` pasa (sintaxis correcta).
- El picker y `ll` probados en PTY/tmux con `TERM=xterm-256color` y `TERM=foot`: apertura, filtrado, navegación, selección, inserción, ejecución, cancelación, prefijo conservado, consultas largas, terminal estrecha y redimensionado. No quedan restos en pantalla.

## Pendiente (opcional, requiere contraseña)
- `chsh -s /usr/bin/zsh` para dejar `zsh` como shell de login. Se ejecuta una sola vez y pide la contraseña de usuario.

## Tecnologías utilizadas
- **Void Linux** - distribución rolling release
- **xbps** - gestor de paquetes de Void
- **zsh** - shell 5.9.2 con plugins integrados
- **starship** - prompt minimalista y cross-shell
- **fastfetch** - sistema información de sistema (alternativa a neofetch)
- **foot** - terminal para Wayland
- **JetBrainsMono Nerd Font** - fuente con iconos Nerd Font
- **zsh/complist** - menú de selección para completado
- **python3** - selector de historial difuso

## Estructura del repositorio
```
void-linux-hguerrero-setup/
├── .zshrc                  - Configuración completa de zsh
├── .config/
│   ├── fastfetch/
│   │   ├── config.jsonc    - Configuración de fastfetch
│   │   └── neko-logo.txt   - Logo pixel-art monocamino (32×27, cian/azul/blanco/gris)
│   ├── starship/
│   │   └── starship.toml   - Configuración de Starship
│   └── foot/
│       ├── foot.ini        - Configuración de foot
│       └── themes/
│           └── noctalia    - Tema Noctalia (foot) - fondo #0a1126, foreground #e1e7f5
├── install.sh              - Script de instalación automatizada
└── README.md               - Este archivo
```

## Diagramas del sistema

### Arquitectura general
```mermaid
graph TD
    A[Usuario] -->|usa terminal| B[Foot Terminal]
    B -->|muestra prompt| C[Starship Prompt]
    B -->|muestra información| D[Fastfetch]
    B -->|ejecuta comandos| E[Zsh Shell]
    E -->|usa configuración| F[.zshrc]
    E -->|usa plugins| G[zsh-autosuggestions]
    E -->|usa plugins| H[zsh-syntax-highlighting]
    E -->|historial difuso| I[history-picker.py]
    C -->|formatea línea| E
    D -->|muestra sistema| B
    
    style A fill:#e1e7f5,stroke:#99b6f2,stroke-width:2px
    style B fill:#0a1126,stroke:#5581d9,stroke-width:2px
    style C fill:#1e2135,stroke:#c0caf3,stroke-width:2px
    style D fill:#0a1126,stroke:#99b6f2,stroke-width:2px
    style E fill:#0a1126,stroke:#99b6f2,stroke-width:2px
    style F fill:#0a1126,stroke:#99b6f2,stroke-width:2px
    style G fill:#0a1126,stroke:#99b6f2,stroke-width:2px
    style H fill:#0a1126,stroke:#99b6f2,stroke-width:2px
    style I fill:#0a1126,stroke:#99b6f2,stroke-width:2px
```

### Flujo de trabajo del historial
```mermaid
flowchart TD
    A[Pulsa ↑] --> A1[Se abre picker difuso]
    A2[Escribe texto] --> A3[Filtra historial por substring]
    A3 --> A4[Coincide: ▍ cian + texto resaltado]
    A4 --> A5[Enter: inserta comando]
    A4 --> A6[Esc: cancela, conserva buffer]
    A5 --> B[Comando en prompt]
    B --> C[Ejecuta comando]
    
    style A1 fill:#0a1126,stroke:#99b6f2
    style A2 fill:#0a1126,stroke:#5581d9
    style A3 fill:#0a1126,stroke:#99b6f2
    style A4 fill:#0a1126,stroke:#99b6f2
    style A5 fill:#0a1126,stroke:#99b6f2
    style A6 fill:#0a1126,stroke:#5581d9
```

### Flujo de instalación
```mermaid
flowchart TD
    A[git clone repositorio] --> B[cd void-linux-hguerrero-setup]
    B --> C[chmod +x install.sh]
    C --> D[./install.sh]
    D --> D1[Instala paquetes xbps]
    D --> D2[Copia .zshrc a ~/]
    D --> D3[Copia starship.toml a ~/.config/]
    D --> D4[Copia fastfetch config + logo]
    D --> D5[Copia foot config + tema]
    D --> D6[Copia history-picker.py]
    D --> D7[cambia shell a zsh]
    D --> E[¡Configuración completa!]
    
    style D1 fill:#0a1126,stroke:#5581d9
    style D2 fill:#0a1126,stroke:#99b6f2
    style D3 fill:#0a1126,stroke:#8581d9
    style D4 fill:#0a1126,stroke:#99b6f2
    style D5 fill:#0a1126,stroke:#99b6f2
    style D6 fill:#0a1126,stroke:#99b6f2
    style D7 fill:#0a1126,stroke:#99b6f2
    style E fill:#1e2135,stroke:#c0caf3
```

## Instalación

### Requisitos previos
- Void Linux instalado
- Conexión a internet
- Permisos de sudo (para instalación de paquetes)
- Conexión a GitHub (para cloner el repositorio)

### Script de instalación
1. Clonar el repositorio:
```bash
git clone https://github.com/hguerrero-dev/void-linux-hguerrero-setup.git
cd void-linux-hguerrero-setup
```
*O usando SSH:*
```bash
git clone git@github.com:hguerrero-dev/void-linux-hguerrero-setup.git
cd void-linux-hguerrero-setup
```

2. Ejecutar el instalador:
```bash
chmod +x install.sh
./install.sh
```

El script configurará automáticamente:
- ✓ Zsh con todos los plugins y configuraciones
- ✓ Starship prompt con formato minimalista
- ✓ Fastfetch con logo pixel-art personalizado
- ✓ Foot terminal con tema Noctalia
- ✓ Historial interactivo difuso (flecha arriba + Ctrl+R)
- ✓ Aliases y funciones útiles (`ll`, `mkcd`, `extract`, etc.)

*Nota: La primera vez que inicie sesión en zsh, ejecute `chsh -s /usr/bin/zsh` para establecerlo como shell predeterminado.*

### Pasos manuales (si es necesario)
Algunos pasos pueden requerir interacción del usuario:
- Cambiar shell predeterminado con `chsh -s /usr/bin/zsh`
- Instalar Nerd Font si no está disponible en los repositorios: `sudo xbps-install -y jetbrainsmono-nerd-font`
- Configurar foot terminal como terminal predeterminada en su gestor de Wayland

## Configuración detallada

### Zsh
La configuración de zsh incluye:
- `compinit` y completado con menú seleccionable
- `autocd` - entrar al directorio escribiéndolo
- `HISTFILE` persistente con `share_history`
- `ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=244'` para sugerencias
- Dos widgets de flecha arriba:
  - `_hist_pick`: selector minimalista en panel centrado con filtros difusos
  - `_hist_pick_ctrl_r`: búsqueda Ctrl+R con el mismo picker
- `list-colors` con resaltado en cian Noctalia (`ma=38;2;10;17;38;48;2;153;182;242`), **sin barra blanca** `\x1b[7m`
- Plugins: `zsh-autosuggestions`, `zsh-syntax-highlighting`
- Aliases: `ff` (fastfetch), `ls` (listado con colores)

### Starship
Configuración moderna y minimalista:
- Mostrar usuario en ciano brillante (`style_user = "bold cyan"`)
- Mostrar directorio con ícono de carpeta y flecha
- Mostrar rama de git con ícono `` y estilo `bold purple`
- Símbolos de éxito/fallo en el prompt (`❯` verde/rojo)
- `add_newline = true` para nueva línea después del prompt
- Formato: `[user]([ path])([ branch])`

### Fastfetch
- Logo tipo heads-up display: cabeza de gato pixel-art monocamino
- 32×27 píxeles, 14 líneas, paleta cian (`#99b6f2`), azul (`#5581d9`), blanco (`#e1e7f5`), gris
- Ocupa 32 columnas + padding derecho 4
- Módulos: OS, Kernel, Paquetes, Shell, WM, Terminal, Fuente
- Hardware: CPU, GPU, Memory, Swap, Display, IP, Git, Colors

### Foot terminal
- Tema Noctalia con fondo `#0a1126` y foreground `#e1e7f5`
- Colores ANSI: cian `#99b6f2`, azul `#5581d9`
- Fuente: JetBrainsMono Nerd Font 11pt
- Bindings: scrollback PageUp/PageDown, clipboard Ctrl+Shift+C/V
- Cursor: estilo beam, sin parpadeo, thickness 1.5

### Historial interactivo
- **Picker difuso**: al pulsar flecha arriba, muestra hasta 8 comandos filtrados por escritura parcial
- **Coincidencia**: prioriza contigua al inicio, luego subsecuencia difusa con bonus por caracteres consecutivos
- **Marcador**: `▍` cian indica la selección actual
- **Navegación**: flechas arriba/abajo, PageUp/PageDown, Home/End
- **Filtrado en vivo**: mientras escribe, filtra el historial usando fuzzy matching
- **Selección**: Enter inserta el comando en el prompt (sin ejecutarlo), Esc o Ctrl-C cancela y conserva el buffer de texto existente
- **Edición**: flechas izquierda/derecha, Home/End, Backspace, Supr para modificar la consulta antes de seleccionar

### Símbolos Nerd Font utilizados en `ll`
- Directorio: ``
- Archivo: ``
- PDF: ``
- Imagen: ``
- Música: ``
- Video: ``
- Comprimido: ``
- Git: `` (simbólico)
- Python: ``
- JavaScript: ``
- C/C++: ``
- Markdown: ``

## Aliases y funciones

### Aliases principales
- `ff` - Ejecuta fastfetch con configuración personalizada
- `ls` - Listado con colores y agrupar directorios (`ls --color=auto --group-directories-first`)

### Funciones zsh
- `ll` - Listado detallado con iconos Nerd Font y colores Noctalia
- `_ll_human` - Formato legible de tamaño (B, K, M, G)
- `_ll_pick` - Asigna iconos y colores por extensión de archivo
- `reload` - Recargar .zshrc
- `mkcd` - Crear directorio y entrar en él
- `extract` - Descomprimir archivos .tar, .zip, .7z, etc.
- `..`, `...`, `....` - Navegar directorios padres
- `xbps-up` - Actualizar sistema (`sudo xbps-install -Su`)
- `xbps-clean` - Limpiar paquetes obsoletos (`sudo xbps-remove -O`)
- `xbps-list-updates` - Listar actualizaciones (`xbps-query -M`)

## Solución de problemas

### Cambiar shell a zsh
Si `chsh -s /usr/bin/zsh` pide contraseña, ingrese la contraseña de su usuario. Esto solo necesita hacerse una vez. El cambio surtirá efecto al cerrar y volver a abrir la terminal.

### Fonts Nerd
Si los íconos no aparecen correctamente:
```bash
sudo xbps-install -y jetbrainsmono-nerd-font
```
O instale manualmente descargando el font desde el repositorio de Nerd Fonts y colocándolo en `~/.local/share/fonts/`.

### Fastfetch no muestra el logo
Verifique que `~/.config/fastfetch/neko-logo.txt` existe y tiene el formato correcto:
- 14 líneas
- Cada línea begins with `\x1b[36m` (cian) y ends with `\x1b[0m` (reset)
- Usa solo bloques Unicode (`█`, `▀`, `▄`) y espacios

### Terminal foot no carga el tema
Asegúrese de que `~/.config/foot/themes/noctalia` existe y que `foot -C` usa el archivo correcto. Reinicie foot o recargue la configuración.

### Historial no filtra correctamente
- Asegúrese de haber ejecutado comandos en la sesión (el historial se carga con `fc -ln -2000`)
- Verifique que los comandos no estén vacíos
- Si usa Ctrl+R, el picker se abrirá con la búsqueda incremental

### Problemas con el menú de completado
Si el resaltado no aparece correcto:
- Verifique que `zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}" 'ma=38;2;10;17;38;48;2;153;182;242'` esté en .zshrc
- Asegúrese de que LS_COLORS esté definido

### Errores de permisos
Algunas funciones (`xbps-up`, `xbps-clean`) requieren sudo. Ejecutarlas como usuario root o ingrese su contraseña cuando se le pida.

### Cambiar de vuelta a bash
Si quiere volver a bash: `chsh -s /usr/bin/bash` y reinicie la sesión.
### 7. Atajos de teclado en Niri
- **`Mod+L` (`Mod+L`)**: Bloquear la pantalla usando `swaylock`.
  - Se ha comentado el atajo `Mod+L` original (`focus-column-right`) para evitar conflictos y se ha añadido el nuevo atajo con `hotkey-overlay-title="Bloquear pantalla" { spawn "swaylock"; }`.
- **`Mod+C` (`Mod+C`)**: Tomar una captura de pantalla usando la acción nativa de Niri.
  - Se ha comentado el atajo `Mod+C` original (`center-column`) para evitar conflictos y se ha añadido el nuevo atajo con `hotkey-overlay-title="Captura de pantalla" { screenshot; }.
- Se ha ejecutado `niri validate` y el resultado es: `config is valid`.

### 8. Paquete `pkg` para XBPS
- Se ha añadido la función `pkg` al final de `~/.zshrc` para gestionar `xbps` con comandos legibles estilo `apt`/`pacman`:
  - `pkg install` / `pkg i`: equivalente a `sudo xbps-install -S`
  - `pkg remove` / `pkg rm`: equivalente a `sudo xbps-remove -R`
  - `pkg search` / `pkg s`: equivalente a `xbps-query -Rs`
  - `pkg update` / `pkg up`: equivalente a `sudo xbps-install -Su`
  - `pkg clean`: equivalente a `sudo xbps-remove -Oo`
  - `pkg list`: equivalente a `xbps-query -l`
  - Si no se proporciona un comando válido, muestra el mensaje de uso.
