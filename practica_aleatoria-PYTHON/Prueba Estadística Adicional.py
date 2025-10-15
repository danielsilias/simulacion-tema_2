# Archivo: 4_prueba_espacios.py
#Este script determina la longitud de los "espacios" entre los números que caen por debajo de un umbral específico (α).

import numpy as np
import matplotlib.pyplot as plt

# --- PARÁMETROS ---
N = 300      # Total de números
ALPHA = 0.25 # Límite inferior (R < Alpha)
# ------------------

print("----------------------------------------------")
print("4. Prueba Estadística Adicional (Prueba de Espacios)")
print("----------------------------------------------")

# 1. Generar números
np.random.seed(42)
R = np.random.rand(N)

# 2. Encontrar los índices donde R < ALPHA (los "éxitos")
indices_exitos = np.where(R < ALPHA)[0]

if len(indices_exitos) < 2:
    print("Insuficientes 'éxitos' (R < ALPHA) para calcular espacios.")
else:
    # 3. Calcular la longitud de los espacios
    # El primer espacio es índice_éxito[0]. Los siguientes son diff(índices)
    espacios = np.diff(indices_exitos) - 1 # Restamos 1 porque el espacio es el número de R_i entre éxitos
    
    # 4. Contar frecuencias de las longitudes de los espacios
    frecuencias_observadas, bins = np.histogram(espacios, bins=np.arange(0, np.max(espacios) + 2) - 0.5)
    longitudes = np.arange(len(frecuencias_observadas))

    print(f"N: {N}, Límite (Alpha): {ALPHA}")
    print("Longitudes de Espacios observadas (desde 0):")
    for l, f in zip(longitudes, frecuencias_observadas):
        print(f"  Espacio {l}: {f} veces")
    
    # 5. Gráfico: Histograma de Longitudes de Espacio
    plt.figure(figsize=(8, 5))
    plt.bar(longitudes, frecuencias_observadas, width=0.8, color='lightcoral', edgecolor='black')
    plt.title("Prueba de Espacios (Longitud de Rachas entre R < Alpha)")
    plt.xlabel("Longitud del Espacio (k)")
    plt.ylabel("Frecuencia Observada")
    plt.xticks(longitudes)
    plt.grid(axis='y', alpha=0.5)
    plt.show()