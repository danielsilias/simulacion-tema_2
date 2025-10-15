# Archivo: 1_prueba_uniformidad.py
#Este script usa numpy para generar los números y matplotlib para el histograma, comparando frecuencias observadas y esperadas.

import numpy as np
import matplotlib.pyplot as plt
from scipy.stats import chi2

# --- PARÁMETROS ---
N = 100  # Total de números
K = 10   # Número de intervalos
# ------------------

print("----------------------------------------------")
print("1. 2.2.1 Prueba de Uniformidad (Chi-Cuadrada)")
print("----------------------------------------------")

# 1. Generar números
np.random.seed(42)
R = np.random.rand(N)

# 2. Clasificar números y obtener frecuencias
frecuencias_observadas, bins = np.histogram(R, bins=K, range=(0, 1))
frecuencias_esperadas = N / K

# 3. Calcular estadístico y valor crítico
chi_cuadrado_calc = np.sum((frecuencias_observadas - frecuencias_esperadas)**2 / frecuencias_esperadas)
grados_libertad = K - 1
valor_critico = chi2.ppf(0.95, grados_libertad)

print(f"N: {N}, K: {K}, Frec. Esperada: {frecuencias_esperadas:.1f}")
print(f"Frecuencias Observadas: {frecuencias_observadas}")
print(f"Estadístico Chi-Cuadrada Calculado: {chi_cuadrado_calc:.4f}")
print(f"Valor Crítico ({grados_libertad} GL, 0.05): {valor_critico:.4f}")

if chi_cuadrado_calc < valor_critico:
    print("Conclusión: Se acepta la hipótesis de uniformidad.")
else:
    print("Conclusión: Se rechaza la hipótesis de uniformidad.")

# 4. Gráfico: Histograma de Frecuencias
plt.figure(figsize=(8, 5))
plt.hist(R, bins=K, range=(0, 1), edgecolor='black', color='skyblue', alpha=0.7, label='Observada')
plt.axhline(y=frecuencias_esperadas, color='red', linestyle='--', linewidth=2, label='Esperada')
plt.title("Prueba de Uniformidad (Chi-Cuadrada)")
plt.xlabel("Intervalo")
plt.ylabel("Frecuencia")
plt.legend()
plt.grid(axis='y', alpha=0.5)
plt.show()