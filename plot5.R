if (!file.exists("readdata.R")) {
  stop("No se encontro 'readdata.R' en el directorio de trabajo.")
}

source("readdata.R")

if (!exists("CalidadDelAire", inherits = FALSE) || !exists("CodigosDeEmision", inherits = FALSE)) {
  stop("'readdata.R' debe crear los objetos CalidadDelAire y CodigosDeEmision.")
}

# Pregunta 5: Fuentes de vehiculos de motor en Baltimore.
es_vehiculo <- grepl("vehicle", CodigosDeEmision$EI.Sector, ignore.case = TRUE)
scc_vehiculo <- CodigosDeEmision$SCC[es_vehiculo]

datos_baltimore <- subset(CalidadDelAire, fips == "24510" & SCC %in% scc_vehiculo)
resumen_baltimore <- aggregate(Emissions ~ year, data = datos_baltimore, sum)
resumen_baltimore <- resumen_baltimore[order(resumen_baltimore$year), ]

colores_anio <- grDevices::hcl.colors(nrow(resumen_baltimore), palette = "Set 2")

png("plot5.png", width = 480, height = 480)
barplot(
  resumen_baltimore$Emissions,
  names.arg = resumen_baltimore$year,
  col = colores_anio,
  main = "Emisiones PM2.5 de vehiculos en Baltimore",
  xlab = "Anio",
  ylab = "Toneladas de PM2.5"
)
legend(
  "topright",
  legend = resumen_baltimore$year,
  fill = colores_anio,
  title = "Anio",
  cex = 0.8,
  bty = "n"
)
dev.off()
