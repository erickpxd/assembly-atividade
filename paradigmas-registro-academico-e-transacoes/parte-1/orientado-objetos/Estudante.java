import java.util.List;

/** Representa um estudante e preserva sua lista de notas encapsulada. */
public final class Estudante {
    private final String nome;
    private final List<Double> notas;

    public Estudante(String nome, List<Double> notas) {
        if (nome == null || nome.isBlank()) {
            throw new IllegalArgumentException("O nome não pode ser vazio.");
        }
        if (notas == null || notas.size() != 3) {
            throw new IllegalArgumentException("São necessárias exatamente três notas.");
        }

        this.nome = nome;
        this.notas = List.copyOf(notas);
    }

    public String getNome() {
        return nome;
    }

    public List<Double> getNotas() {
        return notas;
    }

    public double calcularMedia() {
        return notas.stream()
                .mapToDouble(Double::doubleValue)
                .average()
                .orElse(0.0);
    }
}
