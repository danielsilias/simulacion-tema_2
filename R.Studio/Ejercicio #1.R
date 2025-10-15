# Archivo: 1_Prueba_Uniformidad.R

# Cargar librería para gráficos
library(ggplot2)
set.seed(42) # Semilla para reproducibilidad

# --- PARÁMETROS ---
N <- 100  # Total de números
K <- 10   # Número de intervalos
# ------------------

cat("----------------------------------------------\n")
cat("1. 2.2.1 Prueba de Uniformidad (Chi-Cuadrada)\n")
cat("----------------------------------------------\n")

# 1. Generar números
R <- runif(N)

# 2. Clasificar números y obtener frecuencias observadas
frecuencias_observadas <- table(cut(R, breaks = seq(0, 1, length.out = K + 1), include.lowest = TRUE))
frecuencias_esperadas <- N / K

# 3. Calcular estadístico y valor crítico
chi_cuadrado_calc <- sum((frecuencias_observadas - frecuencias_esperadas)^2 / frecuencias_esperadas)
grados_libertad <- K - 1
valor_critico <- qchisq(0.95, df = grados_libertad)

cat(sprintf("N: %d, K: %d, Frec. Esperada: %.1f\n", N, K, frecuencias_esperadas))
cat(sprintf("Estadístico Chi-Cuadrada Calculado: %.4f\n", chi_cuadrado_calc))
cat(sprintf("Valor Crítico (%.0f GL, 0.05): %.4f\n", grados_libertad, valor_critico))

# 4. Gráfico: Histograma de Frecuencias
datos_frec <- data.frame(
  Frecuencia = as.numeric(frecuencias_observadas),
  Intervalo = names(frecuencias_observadas)
)

ggplot(datos_frec, aes(x = Intervalo, y = Frecuencia)) +
  geom_bar(stat = "identity", fill = "skyblue") +
  geom_hline(yintercept = frecuencias_esperadas, linetype = "dashed", color = "red", size = 1) +
  labs(
    title = "Prueba de Uniformidad (Chi-Cuadrada)",
    subtitle = paste("Chi-Cuadrada:", round(chi_cuadrado_calc, 4), "| Valor Crítico:", round(valor_critico, 4)),
    y = "Frecuencia Observada",
    x = "Intervalo"
  ) +
  theme_minimal()

