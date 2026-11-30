# Ficha del artículo

Es el único lugar con datos propios del artículo; el README es igual en todos
los repositorios.

## Identificación

- **Título:** Ecuador en la encrucijada: El susurro del riesgo país y su efecto en nuestro día a día
- **Descripción del repositorio:** Repositorio con el código de R para el artículo de El Quantificador, "Ecuador en la encrucijada", de Andrés Soria
- **Autoría:** Andrés Soria
- **Fecha de publicación:** 2023-08-18 (fecha del artículo en el sitio; el informe archivado en `documentation/archive/report/report.Rmd` lleva 2023-08-15)
- **Artículo publicado:** https://elquantificador.org/post/economia/2023-08-18-ecuador-en-la-encrucijada/
- **Categoría:** Economía
- **Edición:** Febrero - Agosto 2023

## Estado

Publicado el 2023-08-18. El repositorio se adaptó a la estructura de la
plantilla en noviembre de 2026: `Rscript MASTER.R` corre de punta a punta y
reproduce el gráfico publicado. La serie llega hasta junio de 2023 y no se ha
actualizado.

## Pregunta y alcance

El artículo explica qué es el riesgo país, qué factores explican sus
variaciones en el Ecuador y cómo se relaciona con el gobierno, las empresas y
las personas. La serie es mensual, de julio de 2004 a junio de 2023, para el
Ecuador en su conjunto, y se mide en puntos base. El gráfico estático anota
episodios de crisis y recuperación entre 2019 y 2023.

## Requisitos

- R 4.5.2 (versión con la que se verificó la corrida de noviembre de 2026).
- Paquetes de R para el pipeline: ggplot2, lubridate, purrr, readxl, stringr.
  Para la aplicación Shiny: highcharter, readxl y shiny. Las versiones usadas
  quedan en `outputs/tables/session_info.txt`.
- Paso manual: la serie del BCE se descargó a mano y ya está en `data/raw/`.

## Fuentes de datos

| Fuente | Institución | Periodo | Acceso | Script |
|---|---|---|---|---|
| Riesgo país en puntos base, serie mensual (Información Económica) | Banco Central del Ecuador, <https://www.bce.fin.ec/informacioneconomica/> | 2004-07 a 2023-06 | Manual: versionada en `data/raw/puntos_riesgo_pais.xlsx` (hoja "Puntos básicos", columnas `Periodo` y `Puntos_base`) | `code/analysis/01_describe_riesgo_pais.R` y `code/analysis/shiny/Gráfico Dinámico RP.R` |

La descarga no es automática. El repositorio no documenta la ruta exacta dentro
del portal del BCE ni la fecha de descarga; el README anterior cita el portal
con fecha de consulta 12 de julio de 2023. Por eso el archivo se conserva
versionado en `data/raw/`.

## Salidas

- `outputs/graphs/grafico_riesgo_pais.png`: gráfico estático de líneas del
  riesgo país entre enero de 2019 y junio de 2023, con zonas sombreadas que
  marcan eventos (único gráfico del artículo).
- Aplicación Shiny `code/analysis/shiny/Gráfico Dinámico RP.R`: gráfico
  interactivo (highcharter) con filtro de fechas sobre la serie 2004-2023.
  Está publicada en <https://elquantificadorandressoria1848.shinyapps.io/Codedinamico/>.
  No forma parte de `MASTER.R`; se abre con
  `shiny::runApp("code/analysis/shiny/Gráfico Dinámico RP.R")`.
- `outputs/tables/session_info.txt`: registro de la corrida.

`code/analysis/01_describe_riesgo_pais.R` lee el archivo de Excel, pero
construye el gráfico con los vectores `periodo` y `puntos_base` escritos a mano
en el script (enero de 2019 a junio de 2023). En la revisión de noviembre de
2026 esos 54 valores coinciden con los del Excel. Las cifras que cita el texto
para 2008 y 2009 (3604 y 4731 puntos base) también coinciden con el Excel; el
máximo de 2035 puntos base de agosto de 2023 queda fuera de la serie.

La figura de `article/images/` es la publicada y el pipeline no la
sobrescribe. La corrida de noviembre de 2026 reproduce el mismo gráfico; solo
cambian el color del texto de los ejes y el tamaño de los puntos, por la
versión actual de ggplot2.

## Cambios al adaptar el repositorio

- `code/Gráfico riesgo país.R` pasó a
  `code/analysis/01_describe_riesgo_pais.R`; `code/shiny/` a
  `code/analysis/shiny/`.
- `data/Puntos riesgo país.xlsx` pasó a `data/raw/puntos_riesgo_pais.xlsx`;
  la figura de `figures/` a `outputs/graphs/`; el informe `report/`
  (`report.Rmd` con la aplicación embebida, referencias y estilo) a
  `documentation/archive/report/`, sin cambios. El informe archivado conserva
  sus rutas antiguas.
- En los scripts solo cambiaron las rutas de lectura y escritura.

## README anterior

Texto del README de este repositorio antes de adoptar el README estándar,
conservado sin cambios de contenido para no perder información.

### Riesgo país del Ecuador

Este repositorio contiene el código, datos y reportes para el artículo "Ecuador en la encrucijada: el susurro del riesgo país y su efecto en nuestro día a día" de Andrés Soria publicado en El Quantificador. 

La base de datos y los scripts reproducen tanto un gráfico estático como una aplicación Shiny interactiva. El gráfico estático resalta áreas de crisis y recuperación, mientras que la aplicación permite filtrar el periodo 2004‑2023 y recuerda que los puntos base representan la diferencia entre la tasa de rendimiento de la deuda soberana y la tasa libre de riesgo. Un número mayor de puntos base implica un riesgo percibido mayor.

Para más información, consulta el perfil de GitHub del [autor](https://github.com/andressoria12).

#### Requisitos

-  R (≥4.1)
-  Paquetes a instalarse automáticamente por los scripts. 

#### Cómo reproducir el análisis. 

1.	Reproducir el gráfico estático:
2.	Desde la raíz del proyecto, ejecute source("code/Gráfico riesgo país.R").
3.	El script lee la serie mensual desde data/Puntos riesgo país.xlsx[3], crea un data frame y genera un gráfico de líneas con anotaciones de eventos[1].
4.	La figura se guarda en figures/grafico_riesgo_pais.png[4].
5.	Ejecutar la aplicación Shiny:
6.	Cargue el archivo code/shiny/Gráfico Dinámico RP.R y utilice el botón “Run App”, o bien ejecute shiny::runApp("code/shiny/Gráfico Dinámico RP.R").
7.	La interfaz permite seleccionar un rango de fechas y muestra el riesgo país con highcharter[2]. Los puntos base son la diferencia entre el rendimiento de los bonos soberanos y la tasa libre de riesgo, y un mayor número indica mayor riesgo percibido[2].
8.	Generar el informe:
9.	Abra report/report.Rmd y “Knit to HTML”. El documento incorpora la narrativa del artículo, citas bibliográficas y un módulo Shiny embebido con la misma serie de datos.
10.	El informe utiliza refs.bib y style.csl para dar formato a las referencias.


#### Referencias

- Banco Central del Ecuador—Información Económica. (s. f.). Recuperado 12 de julio de 2023, de https://www.bce.fin.ec/informacioneconomica/
