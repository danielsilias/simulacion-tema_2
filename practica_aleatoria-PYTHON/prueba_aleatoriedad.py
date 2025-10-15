# Archivo: 2_prueba_aleatoriedad.py
#Este script calcula el número de rachas (secuencias ascendentes o descendentes) y las compara con los límites esperados.

import numpy as np
import matplotlib.pyplot as plt
from scipy.stats import norm

# --- PARÁMETROS ---
N = 50  # Total de números
# ------------------

print("----------------------------------------------")
print("2. 2.2.2 Prueba de Aleatoriedad (Rachas)")
print("----------------------------------------------")

# 1. Generar números
np.random.seed(42)
R = np.random.rand(N)

# 2. Contar rachas (cambios de dirección)
signos = np.sign(np.diff(R)) # 1 para subida, -1 para bajada, 0 para igual
# Contar cambios en la secuencia de signos (de 1 a -1 o viceversa)
rachas = np.sum(np.diff(signos[signos != 0]) != 0) + 1

# 3. Calcular límites (aproximación normal)
media_rachas = (2 * N - 1) / 3
varianza_rachas = (16 * N - 29) / 90
desviacion_tipica = np.sqrt(varianza_rachas)

# Z_0.025 = 1.96
limite_inferior = media_rachas - norm.ppf(0.975) * desviacion_tipica
limite_superior = media_rachas + norm.ppf(0.975) * desviacion_tipica

print(f"Tamaño (N): {N}")
print(f"Número de Rachas (Observado): {rachas}")
print(f"Media esperada (μ): {media_rachas:.2f}")
print(f"Límites de aceptación (0.05): [{limite_inferior:.2f}, {limite_superior:.2f}]")

if limite_inferior <= rachas <= limite_superior:
    print("Conclusión: Se acepta la hipótesis de aleatoriedad.")
else:
    print("Conclusión: Se rechaza la hipótesis de aleatoriedad.")

# 4. Gráfico: Secuencia de números
plt.figure(figsize=(8, 5))
plt.plot(R, marker='o', linestyle='-', color='darkgreen', markersize=4)
plt.title(f"Secuencia de Números Pseudoaleatorios (Rachas: {rachas})")
plt.xlabel("Índice (i)")
plt.ylabel(r'$R_i$')
plt.grid(True, linestyle='--', alpha=0.6)
plt.show()