#!/bin/bash

# Caminho da pasta de saída
output_directory="tp1/src/cfg_outputs"
mkdir -p "$output_directory"

# Caminho da pasta de entrada com os arquivos .c
source_dir="$(pwd)/tp1/src/singlesource"  # Usando caminho absoluto baseado no diretório atual

# Níveis de otimização
optimization_levels=("-O0" "-O1" "-O2" "-O3")

# Verifica se o diretório existe
if [ ! -d "$source_dir" ]; then
    echo "Erro: O diretório $source_dir não existe!"
    exit 1
fi

# Loop por cada arquivo .c nas subpastas
find "$source_dir" -type f -name "*.c" | while read -r c_file; do
    base_name=$(basename "$c_file" .c)

    # Cria um diretório para cada programa na saída
    program_output_dir="$output_directory/$base_name"
    mkdir -p "$program_output_dir"

    for opt in "${optimization_levels[@]}"; do
        # Adiciona o sufixo para o nome do arquivo
        opt_suffix=$(echo "$opt" | tr -d '-')
        ir_file="$program_output_dir/${base_name}_${opt_suffix}.ll"
        dot_file="$program_output_dir/${base_name}_${opt_suffix}.dot"
        digraph_file="$program_output_dir/${base_name}_${opt_suffix}.digraph"
        png_file="$program_output_dir/${base_name}_${opt_suffix}.png"

        # Gera a representação intermediária LLVM (.ll)
        echo "Gerando .ll para $c_file com $opt"
        clang -emit-llvm -S -Wno-implicit-int -std=gnu89 "$opt" "$c_file" -o "$ir_file"

        # Gera o arquivo DOT para o programa inteiro
        echo "Gerando .dot para $ir_file"
        opt -passes=dot-cfg "$ir_file" -disable-output

        # Verifica se algum arquivo .dot foi gerado e renomeia corretamente
        for generated_dot in $(find . -name "*.dot"); do
            if [[ -f "$generated_dot" ]]; then
                mv "$generated_dot" "$dot_file"
            fi
        done

        # Renomeia o arquivo .dot para .digraph
        mv "$dot_file" "$digraph_file"

        # Converte o arquivo DIGRAPH (.dot renomeado) para PNG
        echo "Gerando imagem PNG para $digraph_file"
        dot -Tpng "$digraph_file" -o "$png_file"
        echo "Gerado: $png_file"

        # Remove o arquivo .ll
        rm "$ir_file"
    done
done

