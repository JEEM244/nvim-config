# Guía rápida de Neovim

Esta guía está pensada para empezar desde cero. La tecla líder es **Espacio**.

## Idea básica

Neovim tiene modos. No estás escribiendo todo el tiempo:

- **Normal**: moverte, seleccionar y ejecutar acciones.
- **Insert**: escribir texto. Entra con **i**; vuelve a Normal con **Esc**.
- **Visual**: seleccionar texto con **v**.
- **Command**: ejecutar órdenes con **:**.

## Flujo de trabajo

| Acción | Atajo |
| --- | --- |
| Guardar | Espacio + w |
| Buscar archivo | Espacio + ff |
| Buscar texto | Espacio + fg |
| Explorador | Espacio + e |
| Terminal flotante | Espacio + t |
| Siguiente buffer | Tab |
| Buffer anterior | Shift + Tab |
| Volver al lobby | Espacio + L |
| Abrir esta guía | Espacio + ? |
| Menú visual de atajos | Espacio + k |
| Buscar comandos | :Cheatsheet |

## Movimiento

| Acción | Tecla |
| --- | --- |
| Izquierda / abajo / arriba / derecha | h / j / k / l |
| Inicio de línea | 0 |
| Final de línea | $ |
| Siguiente palabra | w |
| Palabra anterior | b |
| Inicio del archivo | gg |
| Final del archivo | G |
| Buscar texto | /texto |
| Siguiente resultado | n |
| Resultado anterior | N |

## Editar

| Acción | Tecla |
| --- | --- |
| Insertar antes del cursor | i |
| Insertar al final de la línea | A |
| Nueva línea debajo | o |
| Borrar carácter | x |
| Borrar palabra | dw |
| Borrar línea | dd |
| Copiar línea | yy |
| Pegar | p |
| Deshacer | u |
| Rehacer | Ctrl + r |

## Desarrollo

| Acción | Atajo |
| --- | --- |
| Ir a definición | gd |
| Referencias | gr |
| Documentación | K |
| Renombrar símbolo | Espacio + rn |
| Acción de código | Espacio + ca |
| Diagnóstico anterior / siguiente | [d / ]d |
| Abrir interfaz Git | Espacio + gg |

## Gestor de plugins

- :Lazy abre el gestor.
- :Lazy sync instala y sincroniza las especificaciones.
- :Lazy update actualiza plugins.
- :checkhealth lazy revisa el gestor.
- :checkhealth vim.lsp revisa LSP.

**Consejo:** aprende primero i, Esc, h/j/k/l, w, b, dd, u y Espacio + ff. No necesitas memorizar todo para empezar.
