import javax.swing.JOptionPane;

public class Main {
    public static void main(String[] args) {

        int cantidad = 0;

        while (cantidad < 5 || cantidad > 15) {
            String c = JOptionPane.showInputDialog("Cuantos puntajes va a ingresar (5 - 15): ");
            cantidad = Integer.parseInt(c);
        }

        int[] notas = new int[cantidad];

        for (int i = 0; i < cantidad; i++) {

            int nota = -1;

            while (nota < 0 || nota > 100) {
                String n = JOptionPane.showInputDialog("Puntaje " + (i + 1) + " (0 - 100): ");
                nota = Integer.parseInt(n);
            }

            notas[i] = nota;
        }

        int suma = 0;
        int mayor = notas[0];
        int menor = notas[0];
        int cont90 = 0;

        for (int i = 0; i < cantidad; i++) {

            suma += notas[i];

            if (notas[i] > mayor) {
                mayor = notas[i];
            }

            if (notas[i] < menor) {
                menor = notas[i];
            }

            if (notas[i] >= 90) {
                cont90++;
            }
        }

        double prom = (double) suma / cantidad;

        int opcion = 0;

        while (opcion != 4) {

            String o = JOptionPane.showInputDialog(
                    "Menu\n" +
                            "1. Ver todos los puntajes\n" +
                            "2. Ver aprobados (mayor o igual a 60)\n" +
                            "3. Ver reprobados (menor a 60)\n" +
                            "4. Salir\n\n" +
                            "Elija una opcion:"
            );

            opcion = Integer.parseInt(o);

            if (opcion == 1) {

                String salida = "Puntajes:\n";
                for (int i = 0; i < cantidad; i++) {
                    salida += notas[i] + "\n";
                }
                salida += "\nMayor: " + mayor +
                        "\nMenor: " + menor +
                        "\nPromedio: " + prom +
                        "\nPuntajes >= 90: " + cont90;

                JOptionPane.showMessageDialog(null, salida);

            } else if (opcion == 2) {

                String salida = "Aprobados:\n";
                for (int i = 0; i < cantidad; i++) {
                    if (notas[i] >= 60) {
                        salida += notas[i] + "\n";
                    }
                }
                JOptionPane.showMessageDialog(null, salida);

            } else if (opcion == 3) {

                String salida = "Reprobados:\n";
                for (int i = 0; i < cantidad; i++) {
                    if (notas[i] < 60) {
                        salida += notas[i] + "\n";
                    }
                }
                JOptionPane.showMessageDialog(null, salida);

            }
        }
    }
}