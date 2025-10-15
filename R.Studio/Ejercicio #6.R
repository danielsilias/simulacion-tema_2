# Archivo: 5_Prueba_Poker.R

# Cargar librería para gráficos
library(ggplot2)
set.seed(42) # Semilla para reproducibilidad

# --- PARÁMETROS ---
N_GRUPOS <- 200 # Número de grupos analizados
M <- 4         # Dígitos por grupo (ej: 4 dígitos de R_i)
# ------------------

cat("----------------------------------------------\n")
cat("5. Prueba Estadística Adicional (Prueba de Poker)\n")
cat("----------------------------------------------\n")

# 1. Generar N_GRUPOS * M dígitos (0-9)
# Simulamos extrayendo dígitos de una secuencia larga de R_i.
digitos <- sample(0:9, size = N_GRUPOS * M, replace = TRUE)
grupos <- split(digitos, rep(1:N_GRUPOS, each = M))

# 2. Clasificar el tipo de "mano" (solo para M=4)
tipos_poker <- sapply(grupos, function(g) {
  n_unicos <- length(unique(g))
  if (n_unicos == 1) {
    return("4 Iguales")
  } else if (n_unicos == 2) {
    return("3 Igual/Par o 2 Pares")
  } else if (n_unicos == 3) {
    return("Un Par")
  } else {
    return("4 Diferentes")
  }
})

frecuencias_observadas <- table(factor(tipos_poker, levels = c("4 Diferentes", "Un Par", "3 Igual/Par o 2 Pares", "4 Iguales")))

# 3. Frecuencias esperadas (para M=4)
# P(4 Diferentes) = 0.5040; P(Un Par) = 0.4320; P(3 Igual/2 Pares) = 0.0630; P(4 Iguales) = 0.0010
probabilidades <- c("4 Diferentes" = 0.5040, "Un Par" = 0.4320, "3 Igual/Par o 2 Pares" = 0.0630, "4 Iguales" = 0.0010)
frecuencias_esperadas <- N_GRUPOS * probabilidades
frecuencias_esperadas_ordenadas <- frecuencias_esperadas[names(frecuencias_observadas)]

cat(sprintf("Grupos (N): %d, Dígitos por grupo (M): %d\n", N_GRUPOS, M))
cat("Frecuencias Observadas:\n")
print(frecuencias_observadas)

# 4. Gráfico: Comparación Observado vs Esperado
datos_grafico <- data.frame(
  Tipo = rep(names(frecuencias_observadas), 2),
  Frecuencia = c(as.numeric(frecuencias_observadas), as.numeric(frecuencias_esperadas_ordenadas)),
  Tipo_Frecuencia = rep(c("Observada", "Esperada"), each = length(frecuencias_observadas))
)

ggplot(datos_grafico, aes(x = Tipo, y = Frecuencia, fill = Tipo_Frecuencia)) +
  geom_bar(stat = "identity", position = position_dodge(width = 0.8), width = 0.7) +
  labs(
    title = "Prueba de Poker (Frecuencia de Manos de 4 Dígitos)",
    y = "Frecuencia",
    x = "Tipo de Combinación",
    fill = "Frecuencia"
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

