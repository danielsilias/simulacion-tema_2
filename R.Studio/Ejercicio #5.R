# Archivo: 6_Metodo_Monte_Carlo.R

# Cargar librería para gráficos
library(ggplot2)
set.seed(42) # Semilla para reproducibilidad

# --- PARÁMETROS ---
N <- 50000 # Número de puntos de prueba
# ------------------

cat("----------------------------------------------\n")
cat("6. 2.3 Método de Monte Carlo (Estimación de Pi)\n")
cat("----------------------------------------------\n")

# 1. Generar N puntos aleatorios (x, y) en [0, 1] x [0, 1]
x <- runif(N)
y <- runif(N)

# 2. Determinar si están dentro del cuadrante del círculo (x^2 + y^2 <= 1)
distancia_sq <- x^2 + y^2
dentro <- distancia_sq <= 1
puntos_dentro_circulo <- sum(dentro)

# 3. Estimar Pi
# Pi = 4 * (Puntos_Dentro / Total_Puntos)
pi_estimado <- 4 * (puntos_dentro_circulo / N)

cat(sprintf("Total de Puntos (N): %d\n", N))
cat(sprintf("Puntos dentro del Cuadrante: %d\n", puntos_dentro_circulo))
cat(sprintf("Estimación de Pi: %.6f\n", pi_estimado))
cat(sprintf("Valor Real de Pi: %.6f\n", pi_estimado))

# 4. Gráfico: Simulación de Monte Carlo
datos_mc <- data.frame(X = x, Y = y, Dentro = dentro)

g_montecarlo <- ggplot(datos_mc, aes(x = X, y = Y, color = Dentro)) +
  geom_point(alpha = 0.5) +
  coord_fixed(ratio = 1, xlim = c(0, 1), ylim = c(0, 1)) + 
  # Dibujar el arco del cuadrante
  stat_function(fun = function(x) sqrt(1 - x^2), 
                geom = "line", color = "red", size = 1.2) + 
  labs(
    title = "Método de Monte Carlo para Estimación de Pi",
    subtitle = paste("Pi estimado:", round(pi_estimado, 6), " (N=", N, ")"),
    x = "Coordenada X",
    y = "Coordenada Y",
    color = "Dentro del Círculo"
  ) +
  theme_minimal()
print(g_montecarlo)

