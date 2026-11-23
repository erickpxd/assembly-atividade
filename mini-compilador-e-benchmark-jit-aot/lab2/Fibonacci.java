import java.util.Locale;

public class Fibonacci {
    // Usa dois acumuladores para calcular F(n) com memória constante.
    private static int fibonacci(int n) {
        int anterior = 0;
        int atual = 1;
        for (int i = 0; i < n; i++) {
            int proximo = anterior + atual;
            anterior = atual;
            atual = proximo;
        }
        return anterior;
    }

    public static void main(String[] args) {
        if (args.length != 2) {
            System.err.println("Uso: java Fibonacci <calculos_por_lote> <lotes>");
            System.exit(1);
        }
        int calculos;
        int lotes;
        try {
            calculos = Integer.parseInt(args[0]);
            lotes = Integer.parseInt(args[1]);
        } catch (NumberFormatException erro) {
            System.err.println("Informe dois inteiros positivos.");
            System.exit(1);
            return;
        }
        if (calculos < 1 || calculos > 1_000_000 || lotes < 1 || lotes > 100) {
            System.err.println("Limites: 1 a 1000000 cálculos e 1 a 100 lotes.");
            System.exit(1);
        }

        for (int lote = 1; lote <= lotes; lote++) {
            long soma = 0;
            long inicio = System.nanoTime();
            // Varia n e publica a soma para manter o resultado observável.
            for (int i = 0; i < calculos; i++) {
                soma += fibonacci(40 - i % 13);
            }
            double tempoMs = (System.nanoTime() - inicio) / 1_000_000.0;
            System.out.printf(Locale.ROOT, "lote=%02d tempo_ms=%.3f soma=%d%n", lote, tempoMs, soma);
        }
    }
}
