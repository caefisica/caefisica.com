# Físicos

[English](../en/fisicos.md)

Cada persona de `data/physicists.json` tiene su página en `/personas/<slug>/`
(ver [personas](contenido.md#personas)). Para escribir sobre alguien, crea
`content/personas/<slug>/index.md` con el mismo `slug` del JSON: esa página
reemplaza a la generada y la misma plantilla le suma los datos del JSON. Se lee
como un artículo de enciclopedia: cada dato enlaza una fuente pública.

## Fuentes

`sources` es la lista de fuentes, en el orden en que se numeran. Cada una tiene
`key`, `title` y `url`. Las entradas de `timeline` las citan con `cite` y el
texto con el shortcode `cite`:

```markdown
Volvió a la PUCP en 2015 {{</* cite "orcid" */>}}.
```

Una clave que no está en `sources` detiene la compilación.

Sirven el registro ORCID, la ficha de la universidad, una nota de prensa de la
universidad y el perfil de OpenAlex. Un perfil de LinkedIn sirve para grados y
puestos, pero pide cuenta para verse: cita primero una fuente abierta si la hay.
De LinkedIn solo se toman grados, puestos y los campos de trabajo que la persona
nombra en su «Acerca de», como una lista breve en palabras nuestras (`fields` en
el JSON), nunca su texto; tampoco publicaciones, fotos ni datos de contacto.

## Front matter

| Campo            | Contenido                                                   |
| ---------------- | ----------------------------------------------------------- |
| `role`           | Puesto actual e institución.                                |
| `fields`         | Campos de investigación. La lista muestra los dos primeros. |
| `studied`        | Universidades donde estudió.                                |
| `collaborations` | Experimentos o colaboraciones.                              |
| `timeline`       | `years`, `text` y `cite` (lista de claves).                 |
| `sources`        | Ver arriba.                                                 |
| `openalex`       | `ids` (autores de OpenAlex) y `maxAuthors`.                 |
| `images`         | Foto opcional. Sin ella, la página muestra la inicial.      |

## Foto

Solo una foto con licencia libre (Wikimedia Commons) o enviada por la persona.
Las fotos de las universidades y de la prensa tienen derechos reservados.

La foto va en `static/images/personas/<slug>.webp` o `.jpg`, cuadrada, de 288
px, con la cara centrada. `data/photos.yaml` guarda su crédito bajo el mismo
slug: autor, licencia, enlace a la licencia y página del archivo en Commons. El
perfil muestra ese crédito, y la compilación falla si una foto no lo tiene. Para
encontrar fotos, la propiedad P18 de Wikidata apunta al archivo de Commons.

## Publicaciones

`bun run researchers` consulta OpenAlex y escribe
`data/researchers/<slug>.json`: total de trabajos y citas, y los seis trabajos
más citados con a lo sumo `maxAuthors` autores. Un autor puede tener varios
perfiles en OpenAlex; `ids` los suma. `maxAuthors` deja fuera los artículos de
las grandes colaboraciones, que firman cientos de personas. Vuelve a correrlo
para actualizar los datos y confirma el JSON.

## Prensa

`data/press.yaml` lista los artículos de prensa escritos por una persona o sobre
ella: `person` (la carpeta del perfil), medio, fecha, título, enlace, `author`
si lo firmó ella, `video` si es un video y `podcast` si es un episodio de
pódcast. El perfil los muestra en «En la prensa», del más reciente al más
antiguo. Un artículo entra solo si nombra a la persona con una institución que
coincide con su perfil; un nombre igual no basta. Un video o un pódcast entra si
es una entrevista en un programa de radio, de televisión o de una serie de
entrevistas, la publique un medio, una institución o un productor independiente,
o si es una nota breve o un testimonio de una institución. `outlet` nombra el
medio que hizo la entrevista, aunque el video lo suba otra institución. Una
charla, un seminario o un coloquio va en grabaciones, y no cuentan un saludo de
aniversario, el canal de la propia persona ni la copia que sube un tercero.

## Mapa de físicos

`/fisicos/` dibuja un globo con las instituciones donde estudiaron o trabajaron
las personas de `data/physicists.json`, y debajo la misma información como
lista, que se ve por institución, por área, por formación o por persona.

`data/physicists.json` no se edita a mano: se genera fuera de este repositorio.
Para corregir a una persona, abre un issue. `fetched` guarda la fecha de la
copia.

### Quién entra

El mapa reúne el mundo de la física, no solo a los físicos. Entra quien:

- tiene un grado terminado en física, astrofísica, biofísica o geofísica en una
  universidad del Perú;
- trabaja en física con otra formación (una ingeniera en teledetección en la
  agencia espacial, un químico en un laboratorio de materiales), siempre que su
  trabajo sea de investigación o de especialista en una ciencia física;
- está en la plantilla de la Sección Física de la PUCP, sea cual sea su grado.

La meteorología y la oceanografía física cuentan como física de la atmósfera y
del océano. El pronóstico de rutina y la geología sin geofísica no cuentan. Un
grado en curso no cuenta, ni uno de educación física, terapia física o docencia.

### Datos

`source` dice de dónde sale cada persona: `ctivitae`, `pucp`, `orcid` o `web`.
Con `web`, `site` nombra el sitio de `url`. `track` dice de qué formación viene
cada persona, y la vista por formación las agrupa. OpenAlex da el área, a partir
de los temas de sus publicaciones, y la obra (`works_count` y `cited_by`).
`places` lista las instituciones con sus coordenadas (`lat` y `lon` nulos si no
tienen ubicación). `people` lista a cada persona con:

| Campo       | Uso                                                                                                                                                                                                                                                                                   |
| ----------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `degree`    | Su grado más alto, «Doctorado en física», o nulo sin grado.                                                                                                                                                                                                                           |
| `track`     | Su formación: física, geofísica, ingeniería u otra.                                                                                                                                                                                                                                   |
| `studied`   | Sus grados, con institución, nivel y años.                                                                                                                                                                                                                                            |
| `works`     | Sus puestos actuales.                                                                                                                                                                                                                                                                 |
| `jobs`      | Todos sus puestos, para la trayectoria del perfil.                                                                                                                                                                                                                                    |
| `path`      | Su ruta: cada parada con su institución y lo que hizo ahí.                                                                                                                                                                                                                            |
| `visits`    | Sus estancias de investigación (`kind` `visit`) y escuelas (`school`), con institución, título, años y `program` cuando las reúne un programa de `programs`.                                                                                                                          |
| `area`      | El área según OpenAlex, o nulo con pocas publicaciones indexadas.                                                                                                                                                                                                                     |
| `fields`    | Opcional: los campos que nombra su «Acerca de» de LinkedIn.                                                                                                                                                                                                                           |
| `orcid`     | Su ORCID, o nulo sin ORCID.                                                                                                                                                                                                                                                           |
| `links`     | Opcional: sus otros perfiles, cada uno con `kind` y `url`. `kind` es un perfil de investigación (`inspire`, `scholar`, `lattes`…), un canal (`linkedin`, `github`, `youtube`) o `web`. Entran los que la persona publica en su ORCID o su ficha de CTI Vitae, o que revisamos a mano. |
| `wikipedia` | Opcional: su artículo en Wikipedia, en español si lo hay. Entra si su elemento de Wikidata lleva su ORCID, o si revisamos a mano que el artículo es sobre esa persona y no un homónimo.                                                                                               |

Un estudio que la persona declara en curso en su ORCID entra en `works` y `jobs`
como «Estudiante de…», hasta la actualidad, cuando su institución tiene fila en
`places` y la persona no tiene ya un puesto actual ahí. Así quien estudia un
posgrado aparece entre quienes están hoy en esa institución.

Un perfil de la PUCP da el grado y la institución pero no los años, así que esos
perfiles ordenan los grados por nivel.

La ruta sigue la carrera en orden: cada grado y cada puesto, actual o pasado,
por su primer año. En el mismo año, el grado va antes que el puesto, y una
entrada sin año sigue a la anterior. Quien vuelve a una institución vuelve a
pasar por ella en la ruta. Un puesto entra solo si su institución tiene fila en
`places`: universidades, centros de investigación, observatorios, hospitales y
organismos técnicos del Estado. Las empresas, los colegios, los ministerios y
los bancos quedan en la trayectoria del perfil, no en la ruta. Una estancia de
investigación en una institución de `places` también es parada; una escuela no,
porque su fila nombra a quien la organizó, no dónde se dictó. La lista por
institución separa a quienes trabajan ahí hoy («Trabajan») de quienes trabajaron
antes («Trabajaron»).

La trayectoria del perfil ordena los grados, puestos, estancias y escuelas de
`studied`, `jobs` y `visits` por su primer año y junta bajo una institución las
entradas seguidas que pasan ahí. Una entrada con `program` enlaza la página del
programa. Un artículo con `timeline` la reemplaza por su lista citada.

`programs` lista las escuelas y los programas de estancias a los que fueron al
menos dos personas: `id`, `name`, la institución que organiza (`place`),
`about`, `links` para postular y `members`, uno por estancia o escuela, con
`slug`, `year`, `kind` y `title`. `content/programas/_content.gotmpl` crea una
página por programa en `/programas/<id>/`.

Al elegir una institución, el globo traza la ruta de cada persona que estudió o
trabajó ahí. Un nombre de esa lista, o la dirección `/fisicos/#ruta-<slug>`,
abre en el panel la ficha de la persona y traza solo su ruta.

`content/personas/_content.gotmpl` crea una página por persona en
`/personas/<slug>/`, con lo que dice el JSON. Así los datos siguen a la vista
cuando CTI Vitae no responde. La página usa la foto de `static/images/personas/`
si existe; la regla de la sección Foto vale también aquí. Sin foto, muestra las
iniciales del nombre y del primer apellido.

Cuando el JSON gana una institución fuera del Perú, corre `bun run landmask`.
Reescribe `assets/maps/land.bin` con la costa detallada alrededor de cada
institución. El globo dibuja sus primeros puntos a cerca de 1° de distancia, así
que 0,2° mantiene suave la costa. Con zoom, el Perú y la caja alrededor de cada
institución en el extranjero pasan a 0,01°, cerca de un kilómetro.

### Formato de `land.bin`

`assets/js/physicists-map.ts` dibuja el globo con estas máscaras de tierra. El
archivo es little-endian:

| Campo        | Tipo  | Contenido                                     |
| ------------ | ----- | --------------------------------------------- |
| cantidad     | `u8`  | Número de máscaras.                           |
| `kind`       | `u8`  | `0` tierra, `1` territorio del Perú.          |
| sur y oeste  | `i32` | Bordes de la máscara, en centésimas de grado. |
| celdas       | `u16` | Celdas por grado.                             |
| ancho y alto | `u16` | Tamaño de la máscara en celdas.               |
| longitud     | `u32` | Bytes que ocupan sus filas.                   |
| filas        | —     | Del sur al norte; ver abajo.                  |

Cada máscara repite los campos desde `kind`. Una fila es una serie de enteros
LEB128: largos alternos de tramo fuera y dentro, que empieza fuera y suma el
ancho. Una celda está dentro cuando su centro cae dentro de los polígonos.
