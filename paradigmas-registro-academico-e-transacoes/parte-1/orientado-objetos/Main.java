import java.util.Comparator;
import java.util.List;

public final class Main {
    private Main() {
    }

    private static Estudante encontrarMelhorEstudante(List<Estudante> estudantes) {
        // O Comparator mantém a regra de seleção junto da operação de busca.
        return estudantes.stream()
                .max(Comparator.comparingDouble(Estudante::calcularMedia))
                .orElseThrow(() -> new IllegalArgumentException(
                        "A lista de estudantes não pode ser vazia."
                ));
    }

    private static List<Estudante> criarEstudantes() {
        return List.of(
                new Estudante("Ana", List.of(8.5, 7.0, 9.0)),
                new Estudante("Bruno", List.of(6.0, 7.5, 8.0)),
                new Estudante("Carla", List.of(9.0, 9.5, 8.5)),
                new Estudante("Diego", List.of(7.0, 6.5, 7.5)),
                new Estudante("Elisa", List.of(8.0, 8.5, 9.5))
        );
    }

    private static void executarTestes() {
        Estudante estudante = new Estudante("Teste", List.of(6.0, 7.5, 9.0));
        if (Math.abs(estudante.calcularMedia() - 7.5) > 0.000001) {
            throw new AssertionError("Cálculo de média incorreto.");
        }

        try {
            encontrarMelhorEstudante(List.of());
            throw new AssertionError("A lista vazia deveria ser rejeitada.");
        } catch (IllegalArgumentException esperado) {
            System.out.println("Testes Java: OK");
        }
    }

    public static void main(String[] args) {
        if (args.length > 0 && args[0].equals("--test")) {
            executarTestes();
            return;
        }

        List<Estudante> estudantes = criarEstudantes();
        System.out.println("Médias dos estudantes:");
        estudantes.forEach(estudante -> System.out.printf(
                "- %s: %.2f%n",
                estudante.getNome(),
                estudante.calcularMedia()
        ));

        Estudante melhor = encontrarMelhorEstudante(estudantes);
        System.out.printf(
                "Melhor estudante: %s (média %.2f)%n",
                melhor.getNome(),
                melhor.calcularMedia()
        );
    }
}
