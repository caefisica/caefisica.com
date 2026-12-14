# Contenido

[English](../en/contenido.md)

Dónde va cada archivo de `content/` y cómo se nombra.

## Estructura

```text
content/
├── unmsm/
│   ├── pregrado/plan-2018/<CÓDIGO>/   guías de curso
│   ├── posgrado/                      maestría y doctorado
│   └── facultad/                      información de la facultad
├── apuntes/<tema>/                    apuntes por tema
├── blog/<NNN-nombre>/index.md         entradas del blog
├── unmsm/docentes/_index.md           lista de quienes dictan los sílabos
├── personas/_content.gotmpl           una página por persona de los registros
├── personas/<slug>/index.md           texto escrito sobre una persona
├── fisicos/_index.md                  el mapa de los físicos peruanos
├── videos/_content.gotmpl             una página por lista de los playlists.yaml
├── tesis/_content.gotmpl              una página por tesis de data/theses.json
├── grabaciones/_index.md              lista de data/recordings.json
├── equipo/_index.md                   el equipo, de data/team.yaml
├── contacto/, privacidad/
├── redes.md
└── _index.md                          portada
```

## Nombres

| Elemento          | Regla                                         | Ejemplo                                    |
| ----------------- | --------------------------------------------- | ------------------------------------------ |
| Carpeta de curso  | Código del curso en mayúsculas.               | `CBE013`                                   |
| Carpeta de sílabo | Semestre académico `AAAA-I` o `AAAA-II`.      | `2022-I`                                   |
| Slug de persona   | Nombre y apellidos en minúsculas con guiones. | `carlos-vladimir-landauro-saenz`           |
| Entrada de blog   | Número de tres cifras y nombre con guiones.   | `003-faq`                                  |
| YAML de recursos  | Cualquier nombre; el shortcode lo cita.       | `books-theoretical.yaml`, `playlists.yaml` |

Hugo pone las direcciones en minúsculas: `CBE013` se publica en
`/unmsm/pregrado/plan-2018/cbe013/`.

## Descripción

`description` dice en una frase qué contiene la página, como «Las ecuaciones de
estado térmica y calórica, y los procesos isotérmico, isobárico e isocórico».
Los buscadores la muestran, y el índice de una sección la pone bajo el título de
la página. Un curso no la muestra ahí: su fila lleva el código y los créditos.
Sin una frase así, deja el campo vacío.

En el índice de una sección principal, la miga del encabezado ya nombra la
sección, así que `headline` es el h1: una frase corta sobre lo que muestra la
sección, como «Quién contrata físicos en el Perú». Sin ella, el título queda
solo para lectores de pantalla y la página abre con su contenido.

`unmsm/pregrado/_index.md` no se publica (`build.render: never`):
`/unmsm/pregrado/` redirige a `plan-2018/`, el único plan.

## Personas

Cada persona tiene una sola página, `/personas/<slug>/`, y el slug es su única
clave. El slug está en uno de dos registros:

- [`data/physicists.json`](../../data/physicists.json): los físicos del mapa.
  Ver [físicos](fisicos.md).
- [`data/people.toml`](../../data/people.toml): los demás, como quienes escriben
  las guías. Cada entrada lleva `slug`, `name` y, si se quiere, `about`.

Un slug no puede estar en los dos. Para escribir sobre una persona, crea
`content/personas/<slug>/index.md`; la plantilla agrega los datos de los
registros. La foto va en `static/images/personas/<slug>.webp` o `.jpg`, y su
origen en [`data/photos.yaml`](../../data/photos.yaml).

La página pone el nombre arriba y, debajo, una entrada que solo es texto
escrito: `role` en una página escrita, si no `about` de `data/people.toml`. Una
persona de `data/physicists.json` sin `role` no tiene entrada; su puesto actual
y su grado más alto con la institución, como «Doctorado, TU Chemnitz», son
datos. Los datos siguen en una fila de celdas de etiqueta y valor, entre dos
rayas, y las secciones vienen después. Cada sección empieza con
`<h2 id="…">Título <span class="count">N</span></h2>`. Una lista de ocho filas o
más muestra cinco y un botón con el resto.

Estos campos nombran a una persona por su slug:

| Dónde                                               | Campo          |
| --------------------------------------------------- | -------------- |
| Sílabo                                              | `professor`    |
| Guía y entrada de blog                              | `contributors` |
| Lista de `playlists.yaml`                           | `person`       |
| Expositor de `data/recordings.json`                 | `slug`         |
| Grupo de investigación (`gi.md`)                    | `head.person`  |
| Miembro de [`data/team.yaml`](../../data/team.yaml) | `person`       |

Un slug que no está en ningún registro detiene la compilación. Una lista de
videos sin `person` muestra el texto de `lecturer` sin enlace.

[`/equipo/`](../../layouts/equipo/list.html) dibuja el organigrama de
`data/team.yaml`, después a los demás autores con su número de publicaciones, y
cómo colaborar. [`/unmsm/docentes/`](../../layouts/docentes/list.html) lista a
cada `professor` de los sílabos con sus cursos.
[`/personas/`](../../layouts/personas/list.html) lista a todos de la A a la Z.

## Crear un archivo

`hugo new content` copia un molde de [`archetypes/`](../../archetypes). Hugo
elige el molde por la primera carpeta del destino; para otros, indícalo con
`--kind`:

| Molde         | Cómo se elige                           |
| ------------- | --------------------------------------- |
| `blog.md`     | Automático en `content/blog/`.          |
| `pregrado.md` | `--kind pregrado`, para guías de curso. |
| `offering.md` | `--kind offering`, para sílabos.        |
| `default.md`  | Cualquier otra carpeta.                 |

```bash
hugo new content --kind pregrado unmsm/pregrado/plan-2018/CFO999/_index.md
```

Los moldes `blog`, `pregrado` y `default` crean la página con `draft: true`;
`offering`, con `draft: false`. `bun run dev` muestra los borradores; la
compilación del sitio (`bun run build`) no los publica.

## Capítulos con original

Un capítulo que adapta otro texto tiene dos vistas en una sola página: el
capítulo y el original, en `/original/` más su dirección. No crees una página
para el original.

1. Pon el original en `transcripts/<fuente>/`, dividido en archivos
   `pXX-cYY.md`.
2. Agrega `source: <fuente>` al front matter del capítulo.
3. En el `_index.md` del curso, pon en cascada `outputs: ["html", "original"]` y
   la línea `originalCredit` que encabeza cada original.
4. Nombra al autor y la licencia una sola vez, en el texto del curso.

Los archivos los escribe el bot de revisión de
[review.rising.sh](https://review.rising.sh); no los edites a mano. El front
matter de cada uno da `status` (`machine`, `disputed`, `blurry` o `checked`) y
`page`. El texto de un archivo `checked` es Markdown sin HTML, y los archivos
`checked` seguidos se leen como un solo texto. Cualquier otro muestra su página,
su estado y un enlace al sitio de revisión, y solo se procesan sus fórmulas; un
`blurry` no muestra texto.

## Formato del texto

El contenido es Markdown procesado por goldmark. Está activado el HTML sin
escapar (`unsafe = true`) y los identificadores de títulos al estilo de GitHub
(`markup.toml`). Para insertar tablas, imágenes, PDF y avisos usa los
[shortcodes](shortcodes.md). Para fórmulas, agrega `math: true` al front matter
y escribe LaTeX: `$...$` o `\(...\)` dentro del texto, `$$...$$` o `\[...\]` en
un bloque. Goldmark no toca lo que va entre esos delimitadores, así que escribe
`\\` y `_` sin escapar. `bun run fix` sí puede confundir una fórmula con
Markdown: escribe `\ast` para el asterisco y no empieces una línea de la fórmula
con `+` o `-`. La compilación falla si un bloque tiene una línea así.

Typst dibuja las fórmulas al compilar el sitio. Si no puede leer una, la
compilación falla y nombra el archivo y la fórmula. Las ecuaciones no se numeran
solas: escribe `\tag{3}` dentro de un bloque para darle el número 3 y
`$\eqref{3}$` en el texto para enlazarlo.

Un enlace a un archivo o carpeta de Google Drive (`/file/d/…` o
`/drive/folders/…`) en el texto o en una lista de libros lleva al mismo elemento
en el índice de Drive (`driveIndex` en `params.toml`), que lo reproduce o lo
muestra. Si el índice no tiene el elemento, envía al lector a Google Drive. El
enlace se escribe tal como lo da Drive; el cambio lo hacen
[`render-link.html`](../../layouts/_markup/render-link.html) y
[`drive-url.html`](../../layouts/_partials/site/drive-url.html).
