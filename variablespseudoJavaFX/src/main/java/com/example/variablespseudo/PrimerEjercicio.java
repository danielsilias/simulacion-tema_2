package com.example.variablespseudo;

import java.util.Arrays;
import java.util.Random;

public class PrimerEjercicio {

        public static void pruebaUniformidad() {
            System.out.println("----------------------------------------------");
            System.out.println("2.2.1 Prueba de Uniformidad (Prueba Chi-Cuadrada)");
            System.out.println("----------------------------------------------");

            final int N = 100; // Total de números a generar
            final int K = 10;  // Número de intervalos
            final double ESPERADO = (double) N / K; // Frecuencia esperada por intervalo

            Random rand = new Random();
            int[] frecuencias = new int[K]; // Frecuencias observadas

            // 1. Generar números y contar frecuencias
            for (int i = 0; i < N; i++) {
                double r = rand.nextDouble(); // Número en [0, 1)
                int intervalo = (int) (r * K); // Asigna al intervalo [0, K-1]
                frecuencias[intervalo]++;
            }

            // 2. Calcular el estadístico Chi-Cuadrada
            double chiCuadrado = 0;
            for (int observada : frecuencias) {
                chiCuadrado += Math.pow(observada - ESPERADO, 2) / ESPERADO;
            }

            // 3. Imprimir resultados
            System.out.println("Números generados (N): " + N);
            System.out.println("Intervalos (K): " + K);
            System.out.println("Frecuencia Esperada (E): " + ESPERADO);
            System.out.println("Frecuencias Observadas (O): " + Arrays.toString(frecuencias));
            System.out.printf("Estadístico Chi-Cuadrada Calculado: %.4f%n", chiCuadrado);

            // (Para un nivel de significancia de 0.05 y 9 grados de libertad,
            // el valor crítico es ~16.919)
            if (chiCuadrado < 16.919) {
                System.out.println("Conclusión (al 5%): Se acepta la hipótesis de uniformidad.");
            } else {
                System.out.println("Conclusión (al 5%): Se rechaza la hipótesis de uniformidad.");
            }
            System.out.println("Valor Crítico Chi-Cuadrada (9 GL, 0.05): 16.919");
        }

// ... Otros métodos ...

    }
