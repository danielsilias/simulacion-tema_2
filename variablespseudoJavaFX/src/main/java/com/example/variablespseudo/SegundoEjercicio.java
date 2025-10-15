package com.example.variablespseudo;

import java.util.Arrays;
import java.util.Random;

public class SegundoEjercicio {

    public static void pruebaAleatoriedad() {
        System.out.println("\n----------------------------------------------");
        System.out.println("2.2.2 Prueba de Aleatoriedad (Prueba de Rachas)");
        System.out.println("----------------------------------------------");

        final int N = 20; // Tamaño de la muestra
        double[] numeros = new double[N];
        Random rand = new Random();

        // Generar 20 números pseudoaleatorios
        for (int i = 0; i < N; i++) {
            numeros[i] = rand.nextDouble();
        }

        // 1. Contar el número de rachas (ascendentes o descendentes)
        int rachas = 1; // Siempre hay al menos 1 racha
        for (int i = 0; i < N - 1; i++) {
            if ((i < N - 2) &&
                    ((numeros[i+1] > numeros[i] && numeros[i+2] < numeros[i+1]) || // Cambio de ascendente a descendente
                            (numeros[i+1] < numeros[i] && numeros[i+2] > numeros[i+1]))) { // Cambio de descendente a ascendente
                rachas++;
            } else if (i == N - 2) {
                // El último cambio cuenta como el fin de la última racha
                if ((numeros[N-1] > numeros[N-2] && numeros[N-2] > numeros[N-3]) ||
                        (numeros[N-1] < numeros[N-2] && numeros[N-2] < numeros[N-3])) {
                    // El último par continúa la racha, pero no la inicia/termina en sí
                } else {
                    rachas++;
                }
            }
        }

        // El cálculo exacto de rachas es más complejo, simplificamos contando cambios de signo de la diferencia
        rachas = 1;
        if (N > 1) {
            boolean ascendente = (numeros[1] > numeros[0]);
            for (int i = 2; i < N; i++) {
                boolean actualAscendente = (numeros[i] > numeros[i-1]);
                if (actualAscendente != ascendente) {
                    rachas++;
                    ascendente = actualAscendente;
                }
            }
        }

        // 2. Imprimir resultados
        System.out.println("Secuencia de números (primeros 10): " + Arrays.toString(Arrays.copyOfRange(numeros, 0, 10)) + "...");
        System.out.println("Tamaño de la muestra (N): " + N);
        System.out.println("Número de Rachas (observado): " + rachas);

        // Los límites de aceptación (alfa=0.05) para N=20 son [6, 16]
        // U_0.025 = 6 y U_0.975 = 16
        if (rachas >= 6 && rachas <= 16) {
            System.out.println("Conclusión (al 5%): Se acepta la hipótesis de aleatoriedad.");
        } else {
            System.out.println("Conclusión (al 5%): Se rechaza la hipótesis de aleatoriedad.");
        }
        System.out.println("Límites de aceptación (N=20, 0.05): [6, 16]");
    }
}
