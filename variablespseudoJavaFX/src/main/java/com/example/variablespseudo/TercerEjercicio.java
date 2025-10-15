package com.example.variablespseudo;

import java.util.Random;

public class TercerEjercicio {

    public static void pruebaIndependencia() {
        System.out.println("\n----------------------------------------------");
        System.out.println("2.2.3 Prueba de Independencia (Prueba de la Serie)");
        System.out.println("----------------------------------------------");

        final int N_PARES = 50; // Número de pares (100 números totales)
        final int D = 4; // Número de celdas por lado (D*D celdas en total)
        final int CELDAS = D * D; // Total de celdas (16)
        final double ESPERADO = (double) N_PARES / CELDAS; // Frecuencia esperada por celda

        Random rand = new Random();
        int[][] frecuencias = new int[D][D]; // Matriz de frecuencias observadas

        // 1. Generar pares y contar frecuencias en la cuadrícula DxD
        for (int i = 0; i < N_PARES; i++) {
            double r_i = rand.nextDouble(); // R_2i-1
            double r_i_plus_1 = rand.nextDouble(); // R_2i

            // Determinar la celda (x, y)
            int celda_x = (int) (r_i * D); // 0 a D-1
            int celda_y = (int) (r_i_plus_1 * D); // 0 a D-1

            frecuencias[celda_x][celda_y]++;
        }

        // 2. Calcular el estadístico Chi-Cuadrada
        double chiCuadrado = 0;
        for (int i = 0; i < D; i++) {
            for (int j = 0; j < D; j++) {
                chiCuadrado += Math.pow(frecuencias[i][j] - ESPERADO, 2) / ESPERADO;
            }
        }

        // 3. Imprimir resultados
        System.out.println("Número de Pares (N): " + N_PARES);
        System.out.println("Tamaño de la Cuadrícula (D x D): " + D + "x" + D + " = " + CELDAS + " celdas");
        System.out.println("Frecuencia Esperada (E): " + ESPERADO);
        System.out.printf("Estadístico Chi-Cuadrada Calculado: %.4f%n", chiCuadrado);

        // (Para 16 celdas, 15 grados de libertad y 0.05, el valor crítico es ~24.996)
        if (chiCuadrado < 24.996) {
            System.out.println("Conclusión (al 5%): Se acepta la hipótesis de independencia.");
        } else {
            System.out.println("Conclusión (al 5%): Se rechaza la hipótesis de independencia.");
        }
        System.out.println("Valor Crítico Chi-Cuadrada (15 GL, 0.05): 24.996");
    }

}
