# Archivo: 3_prueba_independencia.py
#Este script verifica si los pares de números consecutivos están distribuidos uniformemente en el cuadrado unitario, usando la prueba χ 2 en las celdas de una cuadrícula.

import numpy as np
import matplotlib.pyplot as plt
from scipy.stats import chi2

# --- PARÁMETROS ---
N_PARES = 100 # Número de pares (200 números en total)
D = 5         # Número de celdas por lado (DxD = 25 celdas)
# ------------------

print("----------------------------------------------")
print("3. 2.2.3 Prueba de Independencia (Prueba de la Serie)")
print("----------------------------------------------")

# 1. Generar números
np.random.seed(42)
R = np.random.rand(N_PARES * 2)
R_x = R[::2]   # R_1, R_3, R_5, ... (Componente X del par)
R_y = R[1::2] # R_2, R_4, R_6, ... (Componente Y del par)

# 2. Asignar a celdas y obtener frecuencias
# floor(R_i * D) dará un índice de 0 a D-1
celda_x = np.floor(R_x * D).astype(int)
celda_y = np.floor(R_y * D).astype(int)

# Crear la matriz de frecuencias DxD
frecuencias_observadas, _, _ = np.histogram2d(R_x, R_y, bins=D, range=[[0, 1], [0, 1]])

# 3. Calcular estadístico Chi-Cuadrada
CELDAS = D * D
ESPERADO = N_PARES / CELDAS
chi_cuadrado_calc = np.sum((frecuencias_observadas - ESPERADO)**2 / ESPERADO)
grados_libertad = CELDAS - 1
valor_critico = chi2.ppf(0.95, grados_libertad)

print(f"Pares (N): {N_PARES}, Cuadrícula: {D}x{D}")
print(f"Estadístico Chi-Cuadrada Calculado: {chi_cuadrado_calc:.4f}")
print(f"Valor Crítico ({grados_libertad} GL, 0.05): {valor_critico:.4f}")

if chi_cuadrado_calc < valor_critico:
    print("Conclusión: Se acepta la hipótesis de independencia.")
else:
    print("Conclusión: Se rechaza la hipótesis de independencia.")

# 4. Gráfico: Dispersión en el cuadrado unitario
plt.figure(figsize=(6, 6))
plt.scatter(R_x, R_y, alpha=0.6, color='darkblue', s=10)
# Dibujar las líneas de la cuadrícula
for i in range(1, D):
    plt.axvline(i/D, color='gray', linestyle='dotted')
    plt.axhline(i/D, color='gray', linestyle='dotted')

plt.title("Prueba de la Serie (Independencia)")
plt.xlabel(r'$R_{2i-1}$ (Componente X)')
plt.ylabel(r'$R_{2i}$ (Componente Y)')
plt.xlim(0, 1)
plt.ylim(0, 1)
plt.gca().set_aspect('equal', adjustable='box')
plt.show()