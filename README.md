---
title: "Proyecto del Curso 2"
subtitle: "Curso: Análisis exploratorio de datos - Johns Hopkins University (Coursera)"
author: "Juan Rossano"
date: "`r Sys.Date()`"
output: pdf_document
---

# EDA-CourseProject2_Johns_Hopkins_University
## Segundo proyecto del curso  Análisis exploratorio de datos - Johns Hopkins University (Coursera)

### Instrucciones

Las partículas finas (PM2,5) son un contaminante del aire ambiente del que existen pruebas fehacientes de que es perjudicial para la salud humana. En Estados Unidos, la Agencia de Protección del Medio Ambiente (EPA) se encarga de establecer normas nacionales de calidad del aire ambiente para las PM finas y de hacer un seguimiento de las emisiones de este contaminante a la atmósfera. Aproximadamente cada 3 años, la EPA publica su base de datos sobre emisiones de PM2,5. Esta base de datos se conoce como Inventario Nacional de Emisiones (NEI). Puede leer más información sobre el NEI en la página web del [Inventario Nacional de Emisiones de la EPA](http://www.epa.gov/ttn/chief/eiinformation.html)

Para cada año y para cada tipo de fuente de PM, el NEI registra cuántas toneladas de PM2,5 se emitieron desde esa fuente en el transcurso de todo el año. Los datos que utilizará para esta tarea corresponden a 1999, 2002, 2005 y 2008.

### Datos

Los datos para esta tarea están disponibles en la página web del curso como un único archivo zip:

    [Datospara la evaluación por pares](https://d396qusza40orc.cloudfront.net/exdata%2Fdata%2FNEI_data.zip)

El archivo zip contiene dos archivos:

Datos de emisiones de PM2.5 (summarySCC_PM25.rds): Este archivo contiene un marco de datos con todos los datos de emisiones de PM2,5 de 1999, 2002, 2005 y 2008. Para cada año, la tabla contiene el número de toneladas de PM2,5 emitidas por un tipo específico de fuente para todo el año. He aquí las primeras filas.

```{r descargar}
# Descargar y descomprimir
url <- "https://d396qusza40orc.cloudfront.net/exdata%2Fdata%2FNEI_data.zip"
download.file(url, destfile = "data/NEI_data.zip")
unzip("data/NEI_data.zip", exdir = "data")
```

Tabla de códigos de clasificación de fuentes (Source_Classification_Code.rds
Source_Classification_Code.rdsstart color red, start verbatim, Source_Classification_Code.rds, end verbatim, end color red
): Esta tabla proporciona una correspondencia entre las cadenas de dígitos SCC de la tabla de emisiones y el nombre real de la fuente de PM2,5. Las fuentes se clasifican de diferentes maneras, de más generales a más específicas, y puede optar por explorar las categorías que considere más útiles. Por ejemplo, la fuente "10100101" se conoce como "Ext Comb /Electric Gen /Anthracite Coal /Pulverized Coal".

```{r leer}
# Leer los archivos con nombres descriptivos
CalidadDelAire <- readRDS("data/summarySCC_PM25.rds")
CodigosDeEmision <- readRDS("data/Source_Classification_Code.rds")

# Mantener solo los años requeridos por el proyecto
CalidadDelAire <- subset(CalidadDelAire, year %in% c(1999, 2002, 2005, 2008))
```

### Asignación

Abordar las siguientes preguntas y tareas en su análisis exploratorio. Para cada pregunta/tarea deberá realizar un único gráfico. A menos que se especifique lo contrario, puede utilizar cualquier sistema de trazado en R para realizar su trazado.

1. ¿Han disminuido las emisiones totales de PM2,5 en Estados Unidos de 1999 a 2008? Utilizando el sistema de trazadobase, haga un trazado que muestre la emisióntotal de PM2,5 de todas las fuentes para cada uno de los años 1999, 2002, 2005 y 2008.
2. ¿Han disminuido las emisiones totales de PM2,5 en laciudad de Baltimore, Maryland (fips == "24510"
    fips == "24510"start color red, start verbatim, fips == "24510", end verbatim, end color red
    ) de 1999 a 2008? Utilice el sistema de trazadobase para realizar un trazado que responda a esta pregunta.
3. De los cuatro tipos de fuentes indicados por la variabletype
    typestart color red, start verbatim, type, end verbatim, end color red
    (puntuales, no puntuales, en carretera, no de carretera), ¿cuáles de estas cuatro fuentes han visto disminuir sus emisiones de 1999 a 2008 en la ciudad deBaltimore? ¿Cuáles han experimentado un aumento de las emisiones entre 1999 y 2008? Utilice el sistema de trazadoggplot2 para realizar un trazado que responda a esta pregunta.
4. En Estados Unidos, ¿cómo han cambiado las emisiones procedentes de fuentes relacionadas con la combustión de carbón entre 1999 y 2008?
5. ¿Cómo han cambiado las emisiones procedentes de fuentes de vehículos de motor entre 1999 y 2008 en laciudad de Baltimore?
6. Compare las emisiones procedentes de fuentes de vehículos de motor en la ciudad de Baltimore con las emisiones procedentes de fuentes de vehículos de motor enel condado de Los Ángeles, California (fips == "06037"
    fips == "06037"start color red, start verbatim, fips == "06037", end verbatim, end color red
    ). ¿Qué ciudad ha experimentado mayores cambios a lo largo del tiempo en las emisiones de los vehículos de motor?

### Elaboracion

Para cada trazado deberá

* Construir el trazado y guardarlo en unarchivo PNG.
* Crear un archivo de código R separado (plot1.R,plot2.R, etc.) que construya el trazado correspondiente, es decir, 
    el código en trazado1.R construye el trazado trazado1.png. Su archivo de código debe incluir el código para leer 
    los datos de modo que el gráfico pueda reproducirse completamente. También debe incluir el código que crea el 
    archivo PNG. Incluya sólo el código para un único trazado (es decir,plot1.R sólo debe incluir el código 
    para producir plot1.png
* Cargue el archivo PNG en la página de envío de la asignación
* Copie y pegue el código R del archivo R correspondiente en el cuadro de texto en el punto apropiado de la evaluación por pares.
