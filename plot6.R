if (!file.exists("readdata.R")) {
  stop("No se encontro 'readdata.R' en el directorio de trabajo.")
}

source("readdata.R")

if (!exists("CalidadDelAire", inherits = FALSE) || !exists("CodigosDeEmision", inherits = FALSE)) {
  stop("'readdata.R' debe crear los objetos CalidadDelAire y CodigosDeEmision.")
}

library(ggplot2)

# Pregunta 6: Comparacion de emisiones de vehiculos en Baltimore vs Los Angeles.
es_vehiculo <- grepl("vehicle", CodigosDeEmision$EI.Sector, ignore.case = TRUE)
scc_vehiculo <- CodigosDeEmision$SCC[es_vehiculo]

datos_ciudades <- subset(
  CalidadDelAire,
  fips %in% c("24510", "06037") & SCC %in% scc_vehiculo
)

resumen_ciudades <- aggregate(Emissions ~ year + fips, data = datos_ciudades, sum)
resumen_ciudades$Ciudad <- ifelse(
  resumen_ciudades$fips == "24510",
  "Baltimore",
  "Los Angeles"
)

p <- ggplot(resumen_ciudades, aes(x = factor(year), y = Emissions, group = Ciudad, color = Ciudad)) +
  geom_line(linewidth = 1) +
  geom_point(size = 2) +
  labs(
    title = "Emisiones PM2.5 de vehiculos: Baltimore vs Los Angeles",
    x = "Anio",
    y = "Toneladas de PM2.5",
    color = "Ciudad"
  ) +
  theme_minimal(base_size = 11)

ggsave("plot6.png", plot = p, width = 7, height = 5, dpi = 120)
