# JEEM244 Neovim — Cyber-Lounge

Configuración de Neovim para Windows, escrita en Lua y gestionada con lazy.nvim.

## Diseño

- TokyoNight Storm como tema principal: azul profundo con acentos cian y violeta.
- Fondo opaco para conservar contraste; ventanas inactivas ligeramente atenuadas.
- Bufferline sin iconos decorativos.
- Lualine compacta: modo, rama Git, diagnósticos y posición.
- Alpha funciona como lobby manual con Espacio + L; no reemplaza el inicio normal.
- Guía personal en Markdown con Espacio + ? y buscador cheatsheet.nvim con :Cheatsheet.

## Requisitos

- Neovim 0.11.3 o superior.
- Git 2.19 o superior.
- PowerShell.
- Ripgrep para Telescope live_grep.
- Un compilador C compatible para instalar los parsers de Treesitter si no hay binarios disponibles.

## Instalar en Windows

Desde PowerShell:

    git clone --branch migrate/lazy-nvim https://github.com/JEEM244/nvim-config.git "$env:TEMP\nvim-config"
    & "$env:TEMP\nvim-config\scripts\install.ps1" -Branch "migrate/lazy-nvim"

El instalador crea un respaldo de la configuración anterior, copia los archivos y mueve los plugins nativos de site\pack a:

    %LOCALAPPDATA%\nvim\backup\site-pack-pre-lazy\

Los plugins antiguos se conservan ahí y dejan de formar parte de la ruta de carga.

Abre Neovim y ejecuta:

    :Lazy sync

Después revisa:

    :checkhealth lazy
    :checkhealth vim.lsp

## Actualizar

Desde la carpeta del repositorio:

    & ".\scripts\update.ps1" -Branch "migrate/lazy-nvim"

Luego abre Neovim y ejecuta:

    :Lazy sync

## Guardar el lockfile

Cuando Lazy haya instalado los plugins y creado lazy-lock.json, desde la carpeta del repositorio ejecuta:

    & ".\scripts\commit-lock.ps1"

El script copia el lockfile generado en la configuración local al repositorio y crea el commit:

    chore: lock lazy.nvim plugins

## Atajos principales

| Atajo | Acción |
| --- | --- |
| Espacio + e | Explorador |
| Espacio + ff | Buscar archivos |
| Espacio + fg | Buscar texto del proyecto |
| Espacio + fb | Buscar buffers |
| Espacio + t | Terminal flotante |
| Tab / Shift-Tab | Siguiente / anterior buffer |
| gd | Ir a definición |
| K | Documentación |
| Espacio + L | Abrir Cyber-Lounge |
| Espacio + ? | Abrir guía rápida |

Se conservan los atajos del repositorio. Espacio + ? abre cheatsheet.md, Espacio + k muestra WhichKey y :Cheatsheet abre el buscador de cheatsheet.nvim. :CheatsheetGuide abre la guía personal por comando.

## Estructura

- init.lua: bootstrap de lazy.nvim y punto de entrada.
- lua/core: opciones, atajos y autocmds.
- lua/plugins: especificaciones divididas por área.
- cheatsheet.txt: fuente de búsqueda para cheatsheet.nvim.
- cheatsheet.md: guía legible para consulta rápida.
- scripts: instalación, actualización, respaldo, migración de plugins y commit del lockfile.

## Restaurar plugins antiguos

Los plugins nativos anteriores están en:

    %LOCALAPPDATA%\nvim\backup\site-pack-pre-lazy\

Para restaurarlos manualmente, cierra Neovim y mueve las carpetas de plugins a su ubicación original dentro de site\pack\<paquete>\start\. No restaures plugins antiguos mientras Lazy esté gestionando los mismos plugins.
