# JEEM244 — Neovim Cyber-Lounge

Configuración de Neovim para Windows con enfoque de IDE, escrita en Lua y administrada con lazy.nvim.

## Identidad visual

- TokyoNight Storm: azul profundo con acentos cian y violeta.
- Fondo opaco y ventanas inactivas ligeramente atenuadas.
- Bufferline discreta, sin iconos ni botones decorativos.
- Lualine compacta: modo, rama Git, diagnósticos y posición.
- Cyber-Lounge es un lobby manual; no reemplaza el inicio normal.
- WhichKey muestra el menú de atajos en español.

## Cómo se comporta al iniciar

- No abre una pantalla de bienvenida automáticamente.
- Abre el explorador del proyecto a la izquierda.
- Si inicias Neovim con un archivo, ese archivo permanece enfocado en el editor.
- Si ejecutas Neovim sin argumentos, muestra el explorador del directorio actual.
- Cyber-Lounge solo se abre con Espacio + L o :Alpha.

Desde PowerShell:

    cd C:\ruta\de\tu\proyecto
    nvim .

## Herramientas incluidas

| Herramienta | Para qué sirve |
| --- | --- |
| NvimTree | Explorar carpetas y archivos |
| Telescope | Buscar archivos, texto, buffers y comandos |
| LSP + Mason | Definiciones, referencias, diagnósticos y servidores |
| nvim-cmp + LuaSnip | Autocompletado y snippets |
| Treesitter | Resaltado e indentación por lenguaje |
| Conform | Formateo de código con herramientas externas o LSP |
| Trouble | Panel de errores, referencias y símbolos |
| Todo Comments | Encontrar TODO, FIXME, BUG y NOTE |
| Indent Blankline | Guías visuales de indentación |
| Colorizer | Previsualizar colores CSS |
| ToggleTerm | Terminal integrada |
| Gitsigns + Neogit | Cambios y panel Git |
| nvim-dap + DAP UI | Interfaz de depuración; requiere adaptador por lenguaje |

## Atajos principales

La tecla líder es Espacio. Pulsa Espacio y espera el menú contextual. Usa Espacio + k para abrirlo directamente.

| Atajo | Acción |
| --- | --- |
| Espacio e | Mostrar / ocultar explorador |
| Espacio ff | Buscar archivo |
| Espacio fg | Buscar texto en el proyecto |
| Espacio fb | Cambiar de archivo abierto |
| Espacio t | Terminal flotante |
| Espacio xx | Panel de problemas |
| Espacio cs | Símbolos del archivo |
| Espacio cf | Formatear código |
| Espacio rn | Renombrar símbolo |
| Espacio ca | Acciones de código |
| Espacio gg | Panel Git |
| Espacio ? | Abrir la guía |
| Espacio L | Abrir Cyber-Lounge |
| F5 | Iniciar / continuar depuración |
| F10 | Siguiente línea al depurar |
| F11 / F12 | Entrar / salir de función |

Consulta cheatsheet.md para aprender a usar el editor desde cero.

## Requisitos

- Neovim 0.11.3 o superior.
- Git disponible en PATH.
- PowerShell.
- ripgrep para buscar texto con Telescope.
- Los formateadores externos (Prettier, Stylua, Black, PHP-CS-Fixer y CSharpier) deben estar instalados para usarlos.
- La depuración necesita un adaptador DAP configurado para cada lenguaje.
- Un compilador compatible para instalar parsers de Treesitter cuando no haya binarios disponibles.

## Instalación en Windows

Cierra todas las ventanas de Neovim antes de instalar o actualizar.

Desde tu clon local del repositorio:

    git fetch origin
    git switch migrate/lazy-nvim
    git pull --ff-only
    & ".\scripts\install.ps1" -Branch "migrate/lazy-nvim"

El instalador:
1. Crea una copia de seguridad de la configuración anterior.
2. Mueve los plugins nativos de site\pack\*\start\* a %LOCALAPPDATA%\nvim\backup\site-pack-pre-lazy.
3. Copia la configuración basada en lazy.nvim.

Los plugins anteriores —incluidos Catppuccin y Cyberdream— se conservan fuera de la ruta de carga y no se instalan dos veces.

Abre Neovim y ejecuta:

    :Lazy sync

Después revisa:

    :checkhealth lazy
    :checkhealth vim.lsp

## Actualización

Desde la carpeta del repositorio:

    & ".\scripts\update.ps1" -Branch "migrate/lazy-nvim"

Luego abre Neovim y ejecuta :Lazy sync.

## Lockfile

Después de ejecutar :Lazy sync, Lazy crea %LOCALAPPDATA%\nvim\lazy-lock.json. Desde la carpeta del repositorio ejecuta:

    & ".\scripts\commit-lock.ps1"

El script copia el lockfile al repositorio y crea el commit chore: lock lazy.nvim plugins. El archivo no se incluye vacío: debe generarse con la instalación real de los plugins.

## Restaurar plugins anteriores

Los plugins nativos se conservan en:

    %LOCALAPPDATA%\nvim\backup\site-pack-pre-lazy\

Para restaurarlos, cierra Neovim y mueve sus carpetas a la ubicación original dentro de site\pack\<paquete>\start\. No restaures plugins anteriores mientras Lazy gestione los mismos plugins.
