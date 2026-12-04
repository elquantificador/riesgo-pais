# Analysis

## Propósito

Cálculos y figuras del artículo.

## Contenido

- `01_describe_riesgo_pais.R`: gráfico estático del riesgo país de enero de
  2019 a junio de 2023, con zonas que marcan eventos.
- `shiny/Gráfico Dinámico RP.R`: aplicación Shiny con el gráfico interactivo
  de 2004 a 2023. No forma parte de `MASTER.R`; se abre con
  `shiny::runApp("code/analysis/shiny/Gráfico Dinámico RP.R")`. La carpeta
  `shiny/rsconnect/` guarda los datos de su publicación en shinyapps.io.
- `02_export_observable_json.R`: escribe en `outputs/observable/` el mismo
  gráfico de riesgo país, con sus zonas, en JSON para la versión interactiva
  (Observable Plot) del artículo en el sitio de El Quantificador.

## Convención de nombres

`NN_describe_<tema>.R`.

## Dependencias

Lee `data/raw/puntos_riesgo_pais.xlsx` y escribe en `outputs/graphs/`.
