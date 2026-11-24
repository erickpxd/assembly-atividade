#!/usr/bin/env bash
set -euo pipefail
export LC_NUMERIC=C
diretorio=$(cd -- "$(dirname -- "$0")" && pwd)
cd -- "$diretorio"
compilados=$(mktemp -d)
trap 'rm -rf -- "$compilados"' EXIT

javac -encoding UTF-8 -d "$compilados" Fibonacci.java
gcc -std=c11 -O2 -Wall -Wextra -pedantic fibonacci.c -o "$compilados/fibonacci"

calculos=250000
repeticoes=7
lotes=10
java_cmd=(java -cp "$compilados" Fibonacci "$calculos")
c_cmd=("$compilados/fibonacci" "$calculos")
TIMEFORMAT='total_s=%3R'

medir() {
    local linguagem=$1 amostra=$2
    shift 2
    printf '%-4s %02d ' "$linguagem" "$amostra"
    { time "$@" 1; } 2>&1 | paste -sd ' ' -
}

printf 'Fibonacci iterativo | %s calculos por lote\n' "$calculos"
printf '\nTempo total com time (novo processo em cada amostra)\n'
for ((amostra=1; amostra<=repeticoes; amostra++)); do
    # Alterna a ordem de execução para reduzir um viés sistemático de ordem.
    if ((amostra % 2)); then
        medir Java "$amostra" "${java_cmd[@]}"
        medir C "$amostra" "${c_cmd[@]}"
    else
        medir C "$amostra" "${c_cmd[@]}"
        medir Java "$amostra" "${java_cmd[@]}"
    fi
done

printf '\nTempo interno de cada lote (um processo por linguagem)\n'
printf 'Java / JIT\n'
"${java_cmd[@]}" "$lotes"
printf 'C / AOT\n'
"${c_cmd[@]}" "$lotes"
