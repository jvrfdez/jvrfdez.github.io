# Sitio web académico: Javier Fernández-Barrientos

Sitio bilingüe (inglés/español) hecho con [Quarto](https://quarto.org) y publicado gratis en GitHub Pages.

## Estructura

| Archivo | Qué es |
|---|---|
| `index.qmd`, `research.qmd`, `teaching.qmd`, `cv.qmd` | Páginas en **inglés** (raíz del sitio) |
| `es/…qmd` | Las mismas páginas en **español** (mismo nombre de archivo) |
| `_quarto.yml` | Configuración común (título, tema, pie de página) |
| `_quarto-en.yml` / `_quarto-es.yml` | Menú de cada idioma |
| `styles.scss` | Colores y tipografía |
| `files/` | PDFs: `cv.pdf`, artículos, programas de curso |
| `images/` | Foto de perfil (`profile.svg`, reemplazable por `profile.jpg`) y favicon |
| `.github/workflows/publish.yml` | Publica el sitio solo cada vez que haces *push* |

## Publicarlo por primera vez (una sola vez, ~10 minutos)

1. Crea una cuenta en GitHub si no tienes. Tu usuario define la dirección del sitio.
2. Crea un repositorio **público** llamado exactamente `jvrfdez.github.io`. El sitio quedará en `https://jvrfdez.github.io`.
3. Sube todos estos archivos al repositorio (incluida la carpeta oculta `.github`). Lo más simple: GitHub Desktop, o desde RStudio con Git.
4. En el repositorio: **Settings → Pages → Build and deployment → Source: GitHub Actions**.
5. Ve a la pestaña **Actions**: verás "Publicar sitio" corriendo. En 1–2 minutos el sitio está en línea.

Desde ahí, cada cambio que subas se publica solo.

## Editar contenido

- Busca `COMPLETAR` en todo el proyecto (en RStudio: *Edit → Find in Files*) y reemplaza cada marcador.
- Reemplaza `COMPLETAR@correo.cl` por tu correo en `index.qmd` y `es/index.qmd`.
- Google Scholar, ORCID y LinkedIn están comentados con `#` en el encabezado de `index.qmd` y `es/index.qmd`: quita el `#` y pon el link cuando lo tengas.
- **Foto:** copia tu foto a `images/profile.jpg` y cambia `image: images/profile.svg` por `image: images/profile.jpg` (en `es/index.qmd` es `../images/profile.jpg`).
- **CV:** reemplaza `files/cv.pdf` por tu CV, con el mismo nombre.
- **Nueva publicación:** copia un bloque `::: {.pub}` … `:::` en `research.qmd` y `es/research.qmd`.
- Si cambias algo en una página, cámbialo también en su versión del otro idioma.

## Ver el sitio en tu computador antes de publicar

Abre `sitio-web.Rproj` en RStudio y ejecuta `vista_previa.R`. Construye las dos versiones y abre el sitio en el navegador.

> Ojo: el botón **Render** de RStudio sobre una página suelta sirve para revisar el texto, pero solo `vista_previa.R` construye el sitio completo con ambos idiomas.

## Dominio propio (opcional)

Si más adelante compras un dominio (ej. `javierfernandez.cl`), agrégalo en **Settings → Pages → Custom domain** y sigue las instrucciones de DNS de GitHub.
