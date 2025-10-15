package com.example.variablespseudo;

public class QuintoEjercicio {

    public static void ultimometodo () {
        // [1] Definición de Parámetros
        int n = 4; // Cantidad de pares a generar (resultan 2*n valores Normales N(0, 1))
        double PI = Math.PI; // Constante pi para la transformación angular

        System.out.println("--- 3.5 Procedimiento Especial (Box-Muller para N(0, 1)) ---");

        // [2] Bucle de Generación de Pares
        for (int i = 0; i < n; i++) {

            // [3] Generación de Uniformes
            // Se necesitan dos Uniformes independientes (U1 y U2)
            double u1 = Math.random();
            double u2 = Math.random();

            // [4] Cálculo del Primer Valor Normal (Z1)
            // Z1 = sqrt(-2*ln(U1)) * cos(2*pi*U2)
            double z1 = Math.sqrt(-2.0 * Math.log(u1)) * Math.cos(2.0 * PI * u2);

            // [5] Cálculo del Segundo Valor Normal (Z2)
            // Z2 = sqrt(-2*ln(U1)) * sin(2*pi*U2)
            double z2 = Math.sqrt(-2.0 * Math.log(u1)) * Math.sin(2.0 * PI * u2);

            // [6] Impresión del Resultado
            System.out.printf("Par %d: Z1=%.4f, Z2=%.4f\n", i + 1, z1, z2);
        }
    }
}