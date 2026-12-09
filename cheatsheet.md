# Guía de Neovim — JEEM244

Neovim es un editor modal: no funciona exactamente como VS Code. La configuración añade explorador, pestañas, búsqueda, terminal, LSP y paneles para acercarlo a un IDE.

La tecla líder es **Espacio**. Pulsa Espacio y espera un momento: aparecerá el menú de atajos en español.

## 1. Abrir proyectos y archivos

Desde PowerShell, entra a la carpeta de tu proyecto y ejecuta:

```powershell
cd C:\ruta\del\proyecto
nvim .
```

- `nvim .`: abre el proyecto actual.
- `nvim archivo.js`: abre directamente ese archivo.
- Al iniciar sin archivo, aparece el explorador del directorio actual.
- La pantalla Cyber-Lounge no aparece al iniciar. Se abre con `Espacio L` o `:Alpha`.

## 2. Explorador y búsqueda

| Atajo | Qué hace |
| --- | --- |
| `Espacio e` | Mostrar / ocultar explorador |
| `Espacio o` | Enfocar el explorador |
| `Espacio ff` | Buscar archivos por nombre |
| `Espacio fg` | Buscar texto en todo el proyecto |
| `Espacio fb` | Buscar entre archivos abiertos |
| `Espacio fr` | Abrir archivos recientes |
| `Espacio fc` | Buscar comandos |

En el explorador:
- `Enter`: abrir archivo o entrar a carpeta.
- `a`: crear archivo o carpeta.
- `d`: eliminar.
- `r`: renombrar.
- `x` / `c` / `p`: cortar, copiar y pegar.
- `?`: mostrar ayuda del explorador.

## 3. Archivos abiertos y ventanas

| Atajo | Qué hace |
| --- | --- |
| `Tab` / `Shift + Tab` | Siguiente / anterior archivo |
| `Espacio bd` | Cerrar archivo actual |
| `Espacio bp` | Fijar / soltar archivo |
| `Ctrl + h/j/k/l` | Cambiar entre ventanas |
| `Espacio sv` | Dividir verticalmente |
| `Espacio sh` | Dividir horizontalmente |
| `Espacio se` | Igualar tamaños |
| `Espacio sx` | Cerrar división |

## 4. Lo básico para editar

Neovim tiene modos. Si no sabes en cuál estás, pulsa **Esc** para volver al modo Normal.

| Tecla | Acción |
| --- | --- |
| `i` | Escribir antes del cursor |
| `a` | Escribir después del cursor |
| `o` | Crear línea debajo y escribir |
| `Esc` | Volver al modo Normal |
| `:w` | Guardar |
| `:q` | Cerrar |
| `:wq` | Guardar y cerrar |
| `u` | Deshacer |
| `Ctrl + r` | Rehacer |
| `yy` | Copiar línea |
| `dd` | Cortar línea |
| `p` | Pegar |
| `/` + texto | Buscar en el archivo |
| `n` / `N` | Siguiente / anterior coincidencia |

## 5. Herramientas de programación

| Atajo | Qué hace |
| --- | --- |
| `gd` | Ir a la definición |
| `gD` | Ir a la declaración |
| `gr` | Buscar referencias |
| `gi` | Ver implementaciones |
| `K` | Ver documentación |
| `Espacio rn` | Renombrar variable o función |
| `Espacio ca` | Acciones de código |
| `Espacio cf` | Formatear código |
| `Espacio d` | Ver detalle de error |
| `[d` / `]d` | Error anterior / siguiente |
| `Espacio xx` | Panel de errores |
| `Espacio xX` | Errores del archivo actual |
| `Espacio cs` | Símbolos y estructura del archivo |
| `Espacio st` | Buscar TODO, FIXME, BUG y NOTE |

El autocompletado aparece mientras escribes. Usa `Tab` y `Shift + Tab` para moverte por sugerencias y snippets cuando estén disponibles.

## 6. Terminal y Git

| Atajo | Qué hace |
| --- | --- |
| `Espacio t` | Terminal flotante |
| `Espacio th` | Terminal inferior |
| `Espacio tv` | Terminal lateral |
| `Esc Esc` | Salir del modo terminal |
| `Espacio gg` | Abrir panel Git |

## 7. Depuración

| Atajo | Qué hace |
| --- | --- |
| `F5` | Iniciar / continuar |
| `F10` | Ejecutar siguiente línea |
| `F11` | Entrar en función |
| `F12` | Salir de función |
| `Espacio db` | Activar punto de interrupción |
| `Espacio du` | Mostrar / ocultar panel |

La interfaz DAP ya está preparada, pero cada lenguaje necesita su adaptador de depuración. No basta con instalar el plugin.

## 8. Ideas importantes de Vim

- **Modo Normal:** moverte y ejecutar acciones.
- **Modo Insertar:** escribir código.
- **Modo Visual:** seleccionar texto.
- `dw`: borrar una palabra.
- `ciw`: cambiar la palabra bajo el cursor.
- `dd`: borrar una línea.
- `.`: repetir el último cambio.

## 9. Si algo falla

- `:checkhealth`: revisar Neovim.
- `:Mason`: abrir instalador de servidores LSP.
- `:ConformInfo`: revisar formateadores.
- `:LspInfo`: revisar servidores LSP activos.
- `:messages`: consultar mensajes y errores recientes.

No necesitas memorizar todo. Pulsa **Espacio**, espera el menú y elige el comando que necesitas.
