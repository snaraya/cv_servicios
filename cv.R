# ============================================================
# CV web - Soledad Araya
# Edita los datos de esta sección y ejecuta todo el script.
# Se generará index.html, listo para GitHub Pages.
# ============================================================

# Instalar una sola vez si aún no tienes glue:
# install.packages("glue")

library(glue)

# ---- 1. DATOS EDITABLES --------------------------------------

cv <- list(
  nombre = "Soledad",
  apellido = "Araya",
  titular = "Atención al público · Servicio · Trabajo en equipo",
  ciudad = "Santiago, Chile",
  foto = "images/perfil.png",
  email = "snarayaorrego@gmail.com",
  telefono = "+56 9 5110 9956",
  telefono_link = "+56951109956",

  sobre_mi = paste(
    "Soy una persona responsable, organizada y comprometida con entregar",
    "una buena atención. Me interesa desempeñarme en labores de servicio,",
    "cafetería y atención al público, aportando disposición, buen trato",
    "y capacidad para trabajar en equipo."
  ),

  habilidades = c(
    "Trabajo en equipo",
    "Organización y responsabilidad",
    "Resolución de problemas",
    "Adaptabilidad",
    "Aprendizaje rápido",
    "Inglés intermedio",
    "Francés básico",
    "Manejo de Suite de Adobe"
  ),

  disponibilidad = "Inmediata",

  experiencia = list(
    list(
      cargo = "Barista",
      lugar = "Starbucks Príncipe de Gales",
      periodo = "2019",
      detalle = " "
    ),
    list(
      cargo = "Atención al cliente",
      lugar = "Ripley",
      periodo = "2014",
      detalle = " "
    )
  ),

  formacion = list(
    list(
      titulo = "Barista integral",
      institucion = "Academia de Baristas de Chile",
      periodo = "2025"
    )
  ),

  informacion_adicional = paste(
    "Siempre he trabajado en equipo, desde mis trabajos profesionales a mis trabajos en servicios. Desde el año pasado me encuentro en búsqueda de nuevas oportunidades laborales diferentes a lo que estudié. He tomado cursos de barista, fotografía, programación, e incluso de edición utilizando las herramientas de Adobe."
  ),

  # Nombre del archivo PDF que dejarás en la misma carpeta del proyecto.
  archivo_pdf = "cv.pdf"
)

# ---- 2. FUNCIONES PARA GENERAR HTML --------------------------

# Evita que caracteres como &, < y > rompan el HTML.
escapar_html <- function(x) {
  x <- as.character(x)
  x <- gsub("&", "&amp;", x, fixed = TRUE)
  x <- gsub("<", "&lt;", x, fixed = TRUE)
  x <- gsub(">", "&gt;", x, fixed = TRUE)
  x <- gsub('"', "&quot;", x, fixed = TRUE)
  x
}

lista_html <- function(x, clase = "") {
  items <- paste0(
    "<li>", vapply(x, escapar_html, character(1)), "</li>",
    collapse = "\n"
  )
  paste0('<ul class="', clase, '">', items, "</ul>")
}

experiencia_html <- function(x) {
  paste(vapply(x, function(e) {
    glue(
      '<article class="entry">
        <h3>{escapar_html(e$cargo)}</h3>
        <p class="meta">{escapar_html(e$lugar)} · {escapar_html(e$periodo)}</p>
        <p>{escapar_html(e$detalle)}</p>
      </article>'
    )
  }, character(1)), collapse = "\n")
}

formacion_html <- function(x) {
  paste(vapply(x, function(e) {
    glue(
      '<article class="entry">
        <h3>{escapar_html(e$titulo)}</h3>
        <p class="meta">{escapar_html(e$institucion)} · {escapar_html(e$periodo)}</p>
      </article>'
    )
  }, character(1)), collapse = "\n")
}

# ---- 3. CONSTRUIR LA PÁGINA ----------------------------------

html <- glue('
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="description" content="Currículum de {escapar_html(cv$nombre)} {escapar_html(cv$apellido)}">
  <title>{escapar_html(cv$nombre)} {escapar_html(cv$apellido)} | Currículum</title>
  <link rel="stylesheet" href="styles.css">
</head>
<body>
  <main class="page">

    <header class="top">

      <img
        class="portrait"
        src="{escapar_html(cv$foto)}"
        alt="Fotografía de Soledad Araya"
      >

      <div class="identity">
        <p class="eyebrow">CURRÍCULUM</p>

        <h1>
          {escapar_html(cv$nombre)}<br>
          {escapar_html(cv$apellido)}
        </h1>

        <p class="subtitle">
          {escapar_html(cv$titular)}
        </p>
      </div>

    </header>

    <div class="content">
      <aside class="sidebar">
        <section>
          <h2>Contacto</h2>
          <ul class="contact">
            <li><span class="symbol">✉</span><a href="mailto:{escapar_html(cv$email)}">{escapar_html(cv$email)}</a></li>
            <li><span class="symbol">☎</span><a href="tel:{escapar_html(cv$telefono_link)}">{escapar_html(cv$telefono)}</a></li>
            <li><span class="symbol">⌖</span><span>{escapar_html(cv$ciudad)}</span></li>
          </ul>
        </section>

        <section class="ruled">
          <h2>Habilidades</h2>
          {lista_html(cv$habilidades, "bullets")}
        </section>

        <section class="ruled">
          <h2>Disponibilidad</h2>
          <p class="small-copy">{escapar_html(cv$disponibilidad)}</p>
        </section>
      </aside>

      <div class="main-column">
        <section>
          <h2>Sobre mí</h2>
          <p>{escapar_html(cv$sobre_mi)}</p>
        </section>

        <section class="ruled">
          <h2>Experiencia laboral</h2>
          {experiencia_html(cv$experiencia)}
        </section>

        <section class="ruled">
          <h2>Formación</h2>
          {formacion_html(cv$formacion)}
        </section>

        <section class="ruled">
          <h2>Información adicional</h2>
          <p>{escapar_html(cv$informacion_adicional)}</p>
        </section>
      </div>
    </div>

    <footer>
      <a class="download" href="{escapar_html(cv$archivo_pdf)}" download>
        <span aria-hidden="true">↓</span> Descargar CV en PDF
      </a>
    </footer>
  </main>
</body>
</html>
')

# ---- 4. GUARDAR Y ABRIR LA PÁGINA ----------------------------

writeLines(html, "index.html", useBytes = TRUE)

message("¡Listo! Se generó index.html en: ", getwd())

# Abrir en el navegador para revisar el resultado.
browseURL(normalizePath("index.html"))
