# Shortcodes

[English](../en/shortcodes.md)

Los shortcodes están en [`layouts/_shortcodes/`](../../layouts/_shortcodes). Se
usan dentro del Markdown de `content/`.

## `resource-table`

Lista de libros o de listas de reproducción desde un YAML de la carpeta de la
página. Cada fila muestra título, autor y editorial (o docente, canal y número
de videos) y un botón por enlace: la edición y el año de un libro, «Ver lista»
de una lista. Los campos del YAML están en [cursos](cursos.md#libros).

```markdown
{{< resource-table resource="books-theoretical.yaml" type="book" >}}
{{< resource-table resource="playlists.yaml" type="playlist" >}}
```

| Parámetro  | Valores                                                              |
| ---------- | -------------------------------------------------------------------- |
| `resource` | Nombre del YAML dentro de la carpeta de la página. Obligatorio.      |
| `type`     | `book` o `playlist`. Obligatorio; otro valor detiene la compilación. |

## `research-groups`

Grupos de investigación desde el campo `groups` del front matter de la página:
primero un índice por línea de investigación, después una fila por grupo
ordenada por sigla. Sin `groups` la compilación falla. Lo usa
`content/unmsm/facultad/gi.md`.

```yaml
groups:
  - acronym: GISICOF
    name: Grupo de Investigación de Sistemas Complejos Funcionalizados
    url: https://vrip.unmsm.edu.pe/gisicof
    head:
      { person: carlos-vladimir-landauro-saenz, email: clandauros@unmsm.edu.pe }
    lines:
      - Propiedades estructurales de las nanopartículas
```

| Campo     | Valores                                                                                                               |
| --------- | --------------------------------------------------------------------------------------------------------------------- |
| `acronym` | Sigla. Su versión en minúsculas es el ancla de la fila (`#gisicof`).                                                  |
| `name`    | Nombre del grupo. Si es igual a la sigla, se muestra una vez.                                                         |
| `url`     | Página del grupo. Opcional; con ella la fila muestra el botón «VRIP».                                                 |
| `head`    | `email` y, o bien `name`, o bien `person`: el slug de una persona, que enlaza su página. Un slug que no existe falla. |
| `lines`   | Líneas de investigación. Opcional. Escribe la misma línea con el mismo texto en cada grupo, o el índice la separa.    |

```markdown
{{< research-groups >}}
```

## `alert`

Aviso con un icono. El texto va en `text` o entre las etiquetas.

```markdown
{{< alert icon="📌" text="Este curso requiere Cálculo II." />}}
```

| Parámetro | Valores                                                                                            |
| --------- | -------------------------------------------------------------------------------------------------- |
| `icon`    | Texto o emoji que se muestra a la izquierda.                                                       |
| `context` | Variante de color: `warning` (por defecto), `info`, `danger`, `primary`, `dark`, `light` o `white` |
| `text`    | Contenido HTML. Si falta se usa el contenido interior.                                             |

## `infobox-alert`

Recuadro con un icono de información. Acepta `text` o contenido interior, que se
procesa como Markdown.

```markdown
{{< infobox-alert text="En este curso verás los conceptos básicos." />}}
```

## `details`

Bloque desplegable. El primer argumento es el título; el segundo, opcional, se
copia como atributo de `<details>` (por ejemplo `open`).

```text
{{< details "Acerca de los libros" >}}
Texto en Markdown.
{{< /details >}}
```

## `pdf`

Un PDF como documento: una fila con título, tamaño, «Ver» y «Descargar»; «Ver»
despliega el visor. La compilación falla si el archivo no existe.

```markdown
{{< pdf file="plan2018.pdf" title="Plan de estudios 2018" >}}
```

| Parámetro | Valores                                                                                                        |
| --------- | -------------------------------------------------------------------------------------------------------------- |
| `file`    | Nombre del PDF en la carpeta de la página. Una página de un solo archivo lo busca en la carpeta de su sección. |
| `title`   | Nombre del documento. Por defecto, el nombre del archivo.                                                      |
| `open`    | `true` muestra el visor abierto, para una página cuyo contenido es el documento.                               |

## `img` e `img-simple`

Imagen de la carpeta de la página. `src` se busca como fragmento del nombre de
archivo.

```markdown
{{< img src="feynmann.jpg" alt="Feynman en el CERN" caption="© CERN" class="border-0" >}}
{{< img-simple src="3Blue1Brown.png" alt="Miniatura del video" >}}
```

| Parámetro | Shortcode           | Valores                           |
| --------- | ------------------- | --------------------------------- |
| `src`     | `img`, `img-simple` | Fragmento del nombre del archivo. |
| `alt`     | `img`, `img-simple` | Texto alternativo.                |
| `class`   | `img`, `img-simple` | Clases CSS adicionales.           |
| `caption` | `img`               | Pie de imagen en HTML.            |

## `svg`

Gráfico SVG de la carpeta de la página, insertado en el HTML para que sus
colores sigan el tema claro u oscuro. En el archivo usa las variables del sitio:
`var(--accent)` para los datos, `var(--fg)` y `var(--muted)` para el texto y
`var(--line)` para la cuadrícula.

```markdown
{{< svg src="poisson.svg" alt="Barras de la distribución de Poisson" caption="Distribución de Poisson." >}}
```

| Parámetro | Valores                                                 |
| --------- | ------------------------------------------------------- |
| `src`     | Nombre del archivo. Si no existe, la compilación falla. |
| `alt`     | Texto alternativo: describe lo que muestra el gráfico.  |
| `caption` | Pie del gráfico, en texto simple.                       |

## `mermaid`

Diagrama [Mermaid](https://mermaid.js.org). La página debe tener `mermaid: true`
en el front matter; sin él la compilación falla.

```text
{{< mermaid class="text-center" >}}
graph LR
A[Física Matemática III] --> B[Ecuaciones de la Física Matemática]
{{< /mermaid >}}
```

`class` agrega clases CSS al contenedor.

## `transcripcion`

Transcripción automática de apuntes manuscritos, mostrada fragmento por
fragmento. Úsalo en un paquete de página (`content/…/landi-01/index.md`). El
paquete contiene archivos `pXX-cYY.md` que escribe el bot de revisión de
[review.rising.sh](https://review.rising.sh); no los edites a mano. El front
matter de cada archivo da `status` (`machine`, `disputed`, `blurry` o
`checked`), `page` y `reviewers`.

```text
{{< transcripcion >}}
```

Un fragmento sin revisar muestra su página, su estado y un enlace que lo abre en
el sitio de revisión. Su texto no se procesa como Markdown: solo se dibujan sus
fórmulas. Un fragmento `blurry` no muestra texto.

El texto de un fragmento `checked` es Markdown sin HTML. Los fragmentos
`checked` seguidos se leen como un solo texto, sin números de página ni
revisores.

Una fórmula que Typst no puede leer muestra su LaTeX. Un aviso al inicio dice
borrador hasta que todos los fragmentos estén `checked`; entonces la página ya
no muestra aviso. Sin archivos de fragmentos, la página dice que la
transcripción aún no está publicada.
