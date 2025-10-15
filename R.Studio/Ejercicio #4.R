# Archivo: 4_Prueba_Espacios.R

# Cargar librería para gráficos
library(ggplot2)
set.seed(42) # Semilla para reproducibilidad

# --- PARÁMETROS ---
N <- 300      # Total de números
ALPHA <- 0.25 # Límite inferior (R < Alpha)
# ------------------

cat("----------------------------------------------\n")
cat("4. Prueba Estadística Adicional (Prueba de Espacios)\n")
cat("----------------------------------------------\n")

# 1. Generar números
R <- runif(N)

# 2. Encontrar los índices donde R < ALPHA
indices_alfa <- which(R < ALPHA)

# 3. Calcular la longitud de los espacios
# El primer espacio es índice_alfa[1] - 1. Los siguientes son diff(indices_alfa) - 1.
espacios <- c(indices_alfa[1] - 1, diff(indices_alfa) - 1)

# Eliminar espacios negativos (si los hubiera)
espacios <- espacios[espacios >= 0]

# 4. Contar frecuencias de las longitudes de los espacios
# Usar factor para incluir longitudes que no ocurrieron
frecuencias_observadas <- table(factor(espacios, levels = 0:max(espacios, 0)))

cat(sprintf("N: %d, Límite (Alpha): %.2f\n", N, ALPHA))
cat("Longitudes de Espacios observadas:\n")
print(frecuencias_observadas)

# 5. Gráfico: Histograma de Longitudes de Espacio
datos_espacios <- data.frame(
  Longitud = as.numeric(names(frecuencias_observadas)),
  Frecuencia = as.numeric(frecuencias_observadas)
)

ggplot(datos_espacios, aes(x = Longitud, y = Frecuencia)) +
  geom_bar(stat = "identity", fill = "lightcoral") +
  labs(
    title = "Prueba de Espacios",
    subtitle = paste("Límite (Alpha) =", ALPHA),
    y = "Frecuencia Observada",
    x = "Longitud del Espacio (Número de R_i entre éxitos)"
  ) +
  theme_minimal()
