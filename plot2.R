if (!file.exists("readdata.R")) {
  stop("No se encontro 'readdata.R' en el directorio de trabajo.")
}

source("readdata.R")

if (!exists("CalidadDelAire", inherits = FALSE) || !exists("CodigosDeEmision", inherits = FALSE)) {
  stop("'readdata.R' debe crear los objetos CalidadDelAire y CodigosDeEmision.")
}

# Pregunta 2: Emisiones totales en Baltimore (fips 24510).
baltimore <- subset(CalidadDelAire, fips == "24510")
emisiones_baltimore <- aggregate(Emissions ~ year, data = baltimore, sum)
emisiones_baltimore <- emisiones_baltimore[order(emisiones_baltimore$year), ]

png("plot2.png", width = 480, height = 480, units = "px", bg = "transparent")
barplot(
  emisiones_baltimore$Emissions,
  names.arg = emisiones_baltimore$year,
  col = "purple",
  main = "Emisiones PM2.5 en Baltimore",
  xlab = "Anio",
  ylab = "Toneladas de PM2.5"
)
dev.off()
