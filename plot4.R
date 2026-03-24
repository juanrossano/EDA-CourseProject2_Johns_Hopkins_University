if (!file.exists("readdata.R")) {
  stop("No se encontro 'readdata.R' en el directorio de trabajo.")
}

source("readdata.R")

if (!exists("CalidadDelAire", inherits = FALSE) || !exists("CodigosDeEmision", inherits = FALSE)) {
  stop("'readdata.R' debe crear los objetos CalidadDelAire y CodigosDeEmision.")
}

# Pregunta 4: Fuentes relacionadas con combustion de carbon en EEUU.
es_carbon <- grepl("coal", CodigosDeEmision$Short.Name, ignore.case = TRUE) |
  grepl("coal", CodigosDeEmision$EI.Sector, ignore.case = TRUE)

scc_carbon <- CodigosDeEmision$SCC[es_carbon]
datos_carbon <- subset(CalidadDelAire, SCC %in% scc_carbon)
resumen_carbon <- aggregate(Emissions ~ year, data = datos_carbon, sum)
resumen_carbon <- resumen_carbon[order(resumen_carbon$year), ]

png("plot4.png", width = 480, height = 480)
barplot(
  resumen_carbon$Emissions,
  names.arg = resumen_carbon$year,
  col = "steelblue",
  main = "Emisiones PM2.5 de fuentes de carbon en EEUU",
  xlab = "Anio",
  ylab = "Toneladas de PM2.5"
)
dev.off()
