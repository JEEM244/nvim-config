# JEEM244 — Neovim IDE

Configuración de Neovim para Windows con enfoque de IDE: editor, explorador de proyecto, búsqueda, LSP, autocompletado, formateo, terminal, Git, diagnósticos y depuración. Los plugins se administran manualmente; no se usa Lazy.nvim.

## Cómo se comporta al iniciar

- **No abre una pantalla de bienvenida automáticamente.**
- Abre el explorador del proyecto a la izquierda.
- Si inicias Neovim con un archivo, ese archivo permanece abierto en el editor.
- Si ejecutas Neovim sin argumentos, muestra el explorador del directorio actual para que elijas qué abrir.
- Cyber-Lounge solo se abre cuando ejecutas `:Alpha` o pulsas `Espacio` y luego `L`.

Para abrir un proyecto desde PowerShell:

```powershell
cd C:\ruta\de\tu\proyecto
nvim .
```

Para abrir un archivo concreto:

```powershell
nvim .\src\archivo.js
```

## Herramientas incluidas

| Herramienta | Para qué sirve |
| --- | --- |
| NvimTree | Explorar carpetas y archivos del proyecto |
| Telescope | Buscar archivos, texto, buffers y comandos |
| LSP + Mason | Autocompletado inteligente, definiciones, referencias y errores |
| nvim-cmp + LuaSnip | Sugerencias y snippets |
| Conform | Formatear código con herramientas externas o LSP |
| Trouble | Panel de errores, advertencias y símbolos |
| Todo Comments | Encontrar TODO, FIXME, BUG y NOTE |
| Indent Blankline | Guías visuales de indentación |
| Colorizer | Previsualizar colores CSS |
| ToggleTerm | Terminal integrada |
| Gitsigns + Neogit | Cambios Git y panel de control |
| nvim-dap + DAP UI | Interfaz de depuración; requiere un adaptador por lenguaje |

## Atajos principales

La tecla líder es **Espacio**. Pulsa Espacio y espera un instante para ver el menú contextual en español.

| Atajo | Acción |
| --- | --- |
| `Espacio e` | Mostrar / ocultar explorador |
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
| `Espacio L` | Abrir Cyber-Lounge |
| `F5` | Iniciar / continuar depuración |
| `F10` | Siguiente línea al depurar |
| `F11` / `F12` | Entrar / salir de función |

Consulta [cheatsheet.md](cheatsheet.md) para aprender a usar el editor desde cero.

## Instalación y actualización

Instalar desde PowerShell:

```powershell
git clone https://github.com/JEEM244/nvim-config.git "$env:TEMP\nvim-config"
& "$env:TEMP\nvim-config\scripts\install.ps1"
```

Actualizar configuración y plugins:

```powershell
& "$env:LOCALAPPDATA\nvim\scripts\update.ps1"
```

El actualizador crea una copia de seguridad, descarga la configuración y actualiza los plugins existentes. También instala los plugins nuevos declarados en `scripts/install.ps1`.

## Requisitos y notas

- Neovim 0.11 recomendado (0.10 mantiene compatibilidad en la configuración LSP).
- Git y PowerShell disponibles en PATH.
- ripgrep recomendado para buscar texto con Telescope.
- Mason instala automáticamente Prettier, Stylua, Black y PHP-CS-Fixer. CSharpier requiere instalación/configuración manual si trabajas con C#.
- La depuración necesita configurar el adaptador DAP correspondiente al lenguaje.
