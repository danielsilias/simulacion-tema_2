# Archivo: 2_Prueba_Aleatoriedad.R

# Cargar librería para gráficos
library(ggplot2)
set.seed(42) # Semilla para reproducibilidad

# --- PARÁMETROS ---
N <- 50  # Total de números
# ------------------

cat("----------------------------------------------\n")
cat("2. 2.2.2 Prueba de Aleatoriedad (Rachas)\n")
cat("----------------------------------------------\n")

# 1. Generar números
R <- runif(N)

# 2. Contar rachas (cambios de dirección)
signos <- sign(diff(R))
rachas <- 1
if (N > 1) {
  for (i in 2:(N - 1)) {
    # Una racha termina cuando el signo de la diferencia cambia
    if (signos[i] != signos[i-1] && signos[i] != 0 && signos[i-1] != 0) {
      rachas <- rachas + 1
    }
  }
}

# 3. Calcular límites (aproximación normal)
media_rachas <- (2 * N - 1) / 3
varianza_rachas <- (16 * N - 29) / 90
desviacion_tipica <- sqrt(varianza_rachas)
limite_inferior <- media_rachas - qnorm(0.975) * desviacion_tipica
limite_superior <- media_rachas + qnorm(0.975) * desviacion_tipica

cat(sprintf("Tamaño (N): %d\n", N))
cat(sprintf("Número de Rachas (Observado): %d\n", rachas))
cat(sprintf("Límites de aceptación (μ ± 1.96σ): [%.2f, %.2f]\n", limite_inferior, limite_superior))

# 4. Gráfico: Secuencia de números
datos_secuencia <- data.frame(Indice = 1:N, Valor = R)

ggplot(datos_secuencia, aes(x = Indice, y = Valor)) +
  geom_line(color = "darkgreen") +
  geom_point(color = "darkgreen") +
  labs(
    title = "Prueba de Rachas Arriba y Abajo",
    subtitle = paste("Rachas observadas:", rachas, "| Límites [", round(limite_inferior, 2), ",", round(limite_superior, 2), "]"),
    y = expression(R[i]),
    x = "Índice (i)"
  ) +
  theme_minimal()

