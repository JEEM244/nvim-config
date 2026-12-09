# JEEM244 — Neovim

Configuración de Neovim para Windows con herramientas de programación integradas: búsqueda, explorador, LSP, autocompletado, formateo, terminal, Git, diagnósticos y depuración. Los plugins se administran manualmente; no se usa Lazy.nvim.

## La idea de la interfaz

No busca copiar VS Code. Mantiene el editor como centro, con una estética oscura propia en grafito y aqua. Las herramientas aparecen cuando las llamas, para no ocupar espacio ni interrumpir el trabajo.

- **No existe dashboard ni pantalla de bienvenida.**
- `nvim archivo.js`: abre directamente ese archivo.
- `nvim .`: abre el directorio como proyecto en el explorador.
- `nvim` sin argumentos: inicia en un búfer vacío.
- El explorador se muestra u oculta con **Espacio e**.
- Pulsa **Espacio** y espera un instante para ver el menú de atajos en español.

## Herramientas incluidas

| Herramienta | Para qué sirve |
| --- | --- |
| NvimTree | Explorar carpetas y archivos cuando lo necesites |
| Telescope | Buscar archivos, texto, buffers y comandos |
| LSP + Mason | Autocompletado inteligente, definiciones, referencias y errores |
| nvim-cmp + LuaSnip | Sugerencias y snippets |
| Conform | Formatear código |
| Trouble | Panel de errores, advertencias y símbolos |
| Todo Comments | Encontrar TODO, FIXME, BUG y NOTE |
| Indent Blankline | Guías visuales de indentación |
| Colorizer | Previsualizar colores CSS |
| ToggleTerm | Terminal integrada |
| Gitsigns + Neogit | Cambios Git y panel de control |
| nvim-dap + DAP UI | Interfaz de depuración; requiere un adaptador por lenguaje |

## Atajos principales

La tecla líder es **Espacio**.

| Atajo | Acción |
| --- | --- |
| `Espacio e` | Mostrar / ocultar explorador |
| `Espacio o` | Enfocar explorador |
| `Espacio ff` | Buscar archivo |
| `Espacio fg` | Buscar texto en el proyecto |
| `Espacio fb` | Cambiar de archivo abierto |
| `Espacio t` | Terminal flotante |
| `Espacio xx` | Panel de errores |
| `Espacio cs` | Símbolos del archivo |
| `Espacio cf` | Formatear código |
| `Espacio rn` | Renombrar símbolo |
| `Espacio ca` | Acciones de código |
| `Espacio gg` | Panel Git |
| `Espacio ?` | Abrir la guía |
| `F5` | Iniciar / continuar depuración |
| `F10` | Siguiente línea al depurar |
| `F11` / `F12` | Entrar / salir de función |

Consulta [cheatsheet.md](cheatsheet.md) para aprender a usar el editor desde cero.

## Instalación y actualización

Instalar desde PowerShell:

~~~powershell
git clone https://github.com/JEEM244/nvim-config.git "$env:TEMP\nvim-config"
& "$env:TEMP\nvim-config\scripts\install.ps1"
~~~

Actualizar configuración y plugins:

~~~powershell
& "$env:LOCALAPPDATA\nvim\scripts\update.ps1"
~~~

El actualizador crea una copia de seguridad, descarga la configuración y actualiza los plugins existentes. También instala los plugins nuevos declarados en `scripts/install.ps1`.

## Requisitos y notas

- Neovim 0.11 recomendado (0.10 mantiene compatibilidad en la configuración LSP).
- Git y PowerShell disponibles en PATH.
- ripgrep recomendado para buscar texto con Telescope.
- Mason instala automáticamente Prettier, Stylua, Black y PHP-CS-Fixer. CSharpier requiere instalación/configuración manual si trabajas con C#.
- La depuración necesita configurar el adaptador DAP correspondiente al lenguaje.
