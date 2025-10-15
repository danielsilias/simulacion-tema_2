# Archivo: 3_Prueba_Independencia.R

# Cargar librería para gráficos
library(ggplot2)
set.seed(42) # Semilla para reproducibilidad

# --- PARÁMETROS ---
N_PARES <- 100 # Número de pares (200 números en total)
D <- 5         # Número de celdas por lado (DxD = 25 celdas)
# ------------------

cat("----------------------------------------------\n")
cat("3. 2.2.3 Prueba de Independencia (Prueba de la Serie)\n")
cat("----------------------------------------------\n")

# 1. Generar números
R <- runif(N_PARES * 2)
R_x <- R[seq(1, N_PARES * 2, by = 2)] # Componente X del par
R_y <- R[seq(2, N_PARES * 2, by = 2)] # Componente Y del par

# 2. Asignar a celdas y obtener frecuencias
celda_x <- floor(R_x * D) + 1 
celda_y <- floor(R_y * D) + 1 
frecuencias_observadas <- table(celda_x, celda_y)

# 3. Calcular estadístico Chi-Cuadrada
CELDAS <- D * D
ESPERADO <- N_PARES / CELDAS
chi_cuadrado_calc <- sum((frecuencias_observadas - ESPERADO)^2 / ESPERADO)
grados_libertad <- CELDAS - 1
valor_critico <- qchisq(0.95, df = grados_libertad)

cat(sprintf("Pares (N): %d, Cuadrícula: %dx%d\n", N_PARES, D, D))
cat(sprintf("Estadístico Chi-Cuadrada Calculado: %.4f\n", chi_cuadrado_calc))
cat(sprintf("Valor Crítico (%.0f GL, 0.05): %.4f\n", grados_libertad, valor_critico))

# 4. Gráfico: Dispersión en el cuadrado unitario
datos_serie <- data.frame(R_x, R_y)

ggplot(datos_serie, aes(x = R_x, y = R_y)) +
  geom_point(alpha = 0.6, color = "darkblue") +
  # Dibujar las líneas de las celdas
  geom_vline(xintercept = seq(1/D, (D-1)/D, by = 1/D), linetype = "dotted", color = "gray") +
  geom_hline(yintercept = seq(1/D, (D-1)/D, by = 1/D), linetype = "dotted", color = "gray") +
  coord_fixed(ratio = 1) +
  labs(
    title = "Prueba de la Serie (Independencia)",
    subtitle = paste("Chi-Cuadrada:", round(chi_cuadrado_calc, 4), "| Celdas:", CELDAS),
    x = expression(R[i]),
    y = expression(R[i+1])
  ) +
  theme_minimal()

