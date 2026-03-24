if (!file.exists("readdata.R")) {
  stop("No se encontro 'readdata.R' en el directorio de trabajo.")
}

source("readdata.R")

if (!exists("CalidadDelAire", inherits = FALSE) || !exists("CodigosDeEmision", inherits = FALSE)) {
  stop("'readdata.R' debe crear los objetos CalidadDelAire y CodigosDeEmision.")
}

# Pregunta 1: Emisiones totales en EEUU por anio.
emisiones_totales <- aggregate(Emissions ~ year, data = CalidadDelAire, sum)
emisiones_totales <- emisiones_totales[order(emisiones_totales$year), ]

png("plot1.png", width = 480, height = 480,units="px",bg="transparent")
barplot(
  emisiones_totales$Emissions,
  names.arg = emisiones_totales$year,
  col = "gray",
  main = "Emisiones totales PM2.5 en EEUU",
  xlab = "Anio",
  ylab = "Toneladas de PM2.5"
)
dev.off()
