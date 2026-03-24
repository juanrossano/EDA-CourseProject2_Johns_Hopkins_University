# Carga de datos para Project 2 (EDA)
# Este script crea los objetos CalidadDelAire y CodigosDeEmision.

CalidadDelAire <- readRDS("data/summarySCC_PM25.rds")
CodigosDeEmision <- readRDS("data/Source_Classification_Code.rds")

# Mantener solo los anios requeridos por la consigna.
CalidadDelAire <- subset(CalidadDelAire, year %in% c(1999, 2002, 2005, 2008))
