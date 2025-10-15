# Archivo: 6_metodo_monte_carlo.py
#Este script utiliza la generación de números pseudoaleatorios para estimar el valor de π a través de una simulación de puntos aleatorios.

import numpy as np
import matplotlib.pyplot as plt

# --- PARÁMETROS ---
N = 50000 # Número de puntos de prueba
# ------------------

print("----------------------------------------------")
print("6. 2.3 Método de Monte Carlo (Estimación de Pi)")
print("----------------------------------------------")

# 1. Generar N puntos aleatorios (x, y) en [0, 1] x [0, 1]
np.random.seed(42)
x = np.random.rand(N)
y = np.random.rand(N)

# 2. Determinar si están dentro del cuadrante del círculo (x^2 + y^2 <= 1)
distancia_sq = x**2 + y**2
dentro = distancia_sq <= 1
puntos_dentro_circulo = np.sum(dentro)

# 3. Estimar Pi
pi_estimado = 4 * (puntos_dentro_circulo / N)

print(f"Total de Puntos (N): {N}")
print(f"Puntos dentro del Cuadrante: {puntos_dentro_circulo}")
print(f"Estimación de Pi: {pi_estimado:.6f}")
print(f"Valor Real de Pi: {np.pi:.6f}")

# 4. Gráfico: Simulación de Monte Carlo
plt.figure(figsize=(6, 6))
# Separar puntos dentro y fuera para colorear
x_dentro = x[dentro]
y_dentro = y[dentro]
x_fuera = x[~dentro]
y_fuera = y[~dentro]

plt.scatter(x_fuera, y_fuera, alpha=0.5, s=5, color='orange', label='Fuera del Círculo')
plt.scatter(x_dentro, y_dentro, alpha=0.5, s=5, color='blue', label='Dentro del Círculo')

# Dibujar el arco del cuadrante
t = np.linspace(0, np.pi/2, 100)
plt.plot(np.cos(t), np.sin(t), color='red', linewidth=2, label='Arco del Círculo')

plt.title(f"Método de Monte Carlo (Estimación de $\pi={pi_estimado:.6f}$)")
plt.xlabel("Coordenada X")
plt.ylabel("Coordenada Y")
plt.xlim(0, 1)
plt.ylim(0, 1)
plt.gca().set_aspect('equal', adjustable='box')
plt.legend()
plt.grid(True, linestyle='--', alpha=0.5)
plt.show()