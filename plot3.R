if (!file.exists("readdata.R")) {
  stop("No se encontro 'readdata.R' en el directorio de trabajo.")
}

source("readdata.R")

if (!exists("CalidadDelAire", inherits = FALSE) || !exists("CodigosDeEmision", inherits = FALSE)) {
  stop("'readdata.R' debe crear los objetos CalidadDelAire y CodigosDeEmision.")
}

library(ggplot2)

# Pregunta 3: Emisiones por tipo de fuente en Baltimore.
baltimore <- subset(CalidadDelAire, fips == "24510")
resumen_tipo <- aggregate(Emissions ~ year + type, data = baltimore, sum)

p <- ggplot(resumen_tipo, aes(x = factor(year), y = Emissions, group = type, color = type)) +
  geom_line(linewidth = 1) +
  geom_point(size = 2) +
  labs(
    title = "Emisiones PM2.5 por tipo de fuente en Baltimore",
    x = "Anio",
    y = "Toneladas de PM2.5",
    color = "Tipo"
  ) +
  theme_minimal(base_size = 11)

ggsave("plot3.png", plot = p, width = 7, height = 5, dpi = 120)
