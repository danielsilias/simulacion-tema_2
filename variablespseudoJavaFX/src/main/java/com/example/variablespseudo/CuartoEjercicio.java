package com.example.variablespseudo;

import java.util.Random;

import static com.example.variablespseudo.PrimerEjercicio.pruebaUniformidad;
import static com.example.variablespseudo.QuintoEjercicio.ultimometodo;
import static com.example.variablespseudo.SegundoEjercicio.pruebaAleatoriedad;
import static com.example.variablespseudo.TercerEjercicio.pruebaIndependencia;

public class CuartoEjercicio {


    public static void metodoMonteCarlo() {
        System.out.println("\n----------------------------------------------");
        System.out.println("2.3 Método de Monte Carlo (Estimación de Pi)");
        System.out.println("----------------------------------------------");

        final int N = 1000000; // Número de puntos de prueba
        int puntosDentroCirculo = 0;
        Random rand = new Random();

        // 1. Generar N puntos aleatorios
        for (int i = 0; i < N; i++) {
            // Genera coordenadas x, y uniformes en [0, 1)
            double x = rand.nextDouble();
            double y = rand.nextDouble();

            // Distancia al cuadrado desde el origen
            double distanciaAlCuadrado = x * x + y * y;

            // 2. Contar si el punto cae dentro del cuadrante del círculo
            // La ecuación del círculo es x^2 + y^2 = 1.
            if (distanciaAlCuadrado <= 1) {
                puntosDentroCirculo++;
            }
        }

        // 3. Estimar Pi
        // Área_Cuadrante / Área_Cuadrado = (pi * r^2 / 4) / r^2 = pi / 4
        // En nuestro caso r=1. La proporción es (puntos_dentro / N) = pi / 4
        // Por lo tanto, pi = 4 * (puntos_dentro / N)
        double piEstimado = 4.0 * puntosDentroCirculo / N;

        // 4. Imprimir resultados
        System.out.println("Total de Puntos (N): " + N);
        System.out.println("Puntos dentro del Cuadrante: " + puntosDentroCirculo);
        System.out.printf("Estimación de Pi: %.6f%n", piEstimado);
        System.out.printf("Valor Real de Pi: %.6f%n", Math.PI);
    }

    // Método principal para ejecutar todos los ejercicios
    public static void main(String[] args) {
        pruebaUniformidad();
        pruebaAleatoriedad();
        pruebaIndependencia();
        metodoMonteCarlo();
        ultimometodo();
    }
}
