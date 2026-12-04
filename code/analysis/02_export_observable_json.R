# ============================================================
# Datos del gráfico interactivo del artículo
# Author: Daniel Sánchez Pazmiño
# Purpose: Escribir el gráfico de riesgo país del artículo (enero de 2019
#   a junio de 2023) en JSON para Observable Plot en el sitio de El
#   Quantificador. La serie mensual del Banco Central del Ecuador es la
#   misma que 01_describe_riesgo_pais.R escribe a mano, y las zonas
#   sombreadas son las de ese script.
# Inputs:  data/raw/puntos_riesgo_pais.xlsx
# Outputs: outputs/observable/grafico1.json
# ============================================================

# 0. Setup ----

library(dplyr)
library(jsonlite)
library(readxl)
library(stringr)

source_script <- "code/analysis/02_export_observable_json.R"
output_dir <- "outputs/observable"

dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# Las zonas del gráfico de R tienen relleno rojo, verde o gris60 con alpha
# 0,1. El renderer pinta las zonas con opacidad 0,65, así que estos colores
# dan el mismo tono final sobre fondo blanco.

zone_red <- "#ffd8d8"
zone_green <- "#d8ffd8"
zone_grey <- "#efefef"

# 1. Read inputs ----

country_risk <- read_excel("data/raw/puntos_riesgo_pais.xlsx")

# 2. Prepare data ----

country_risk <-
  country_risk |>
  mutate(month = as.Date(Periodo)) |>
  filter(month >= as.Date("2019-01-01"), month <= as.Date("2023-06-01")) |>
  transmute(
    month = format(month),
    series = "Riesgo país",
    basis_points = Puntos_base
  )

# Zonas del gráfico, en el orden de la nota del artículo.

zones <- tribble(
  ~start, ~end, ~fill,
  "2019-10-01", "2019-12-01", zone_red,
  "2020-02-01", "2020-04-01", zone_red,
  "2020-07-01", "2020-09-01", zone_green,
  "2021-01-01", "2021-04-01", zone_green,
  "2022-05-01", "2022-09-01", zone_red,
  "2023-01-01", "2023-03-01", zone_red,
  "2023-04-01", "2023-06-01", zone_grey
)

# 3. Write outputs ----

chart <- list(
  id = "riesgo-pais-2023-grafico1",
  kind = "line-events",
  config = list(
    x = "month", y = "basis_points", series = "series",
    palette = list("Riesgo país" = "#000000"),
    y_domain = c(0, 5500), y_ticks = seq(500, 5500, 1000),
    y_label = "Puntos base (1 = 0.01%)",
    bands = zones,
    heading = list(
      title = "Riesgo país Ecuador 2019-2023",
      subtitle = paste(
        "Puntos base mensuales de los bonos soberanos sobre la tasa libre",
        "de riesgo"
      )
    ),
    source_note = str_squish(paste(
      "El riesgo país indica la diferencia entre la tasa de interés de los",
      "bonos soberanos del gobierno de un país (riesgosa) y la tasa de",
      "interés libre de riesgo (bonos E.E.U.U.). Un punto base es 0.01%. La",
      "primera zona roja del gráfico denota el período de la crisis política",
      "causada por el paro nacional en octubre del 2019. La segunda zona roja",
      "indica al inicio de la pandemia del COVID-19 a finales de febrero. La",
      "primera zona verde es la disminución asociada con el préstamo del",
      "FMI. La segunda zona verde indica la caída del RP durante",
      "posicionamiento del gobierno de Guillermo Lasso (CREO). La tercera",
      "zona roja muestra el período donde de otro paro nacional que tomó",
      "fuerza en Julio 2022. Por último, se denota una zona roja en el",
      "comienzo del 2023 donde se observó inestabilidad del gobierno durante",
      "el juicio político al presidente Guillermo Lasso. Finalmente en gris",
      "se denotan los eventos en curso a la fecha de elaboración del gráfico",
      "tras la disolución de la Asamblea Nacional por \"muerte cruzada\".",
      "Datos del Banco Central del Ecuador."
    ))
  ),
  source_script = source_script,
  data = country_risk
)

write_json(
  chart,
  paste0(output_dir, "/grafico1.json"),
  auto_unbox = TRUE,
  pretty = TRUE,
  digits = NA
)
