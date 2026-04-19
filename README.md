# Análise de Fluxo de Controle e Otimização com LLVM

Este projeto automatiza a geração de Grafos de Fluxo de Controle (CFG) e analisa como diferentes níveis de otimização de um compilador impactam a estrutura lógica de programas escritos em C.

## Tecnologias Utilizadas

* **LLVM Infrastructure:** Clang, Opt, LLC.
* **Graphviz:** Para a renderização dos arquivos `.dot` em imagens PNG.
* **Bash/Python:** Script de automação para o pipeline de compilação.

## O que este projeto faz?

1. Transforma código fonte C em representação intermediária (IR) do LLVM.
2. Aplica diferentes níveis de otimização (-O1, -O2, -O3).
3. Gera Grafos de Fluxo de Controle para cada função e nível de otimização.
4. Analisa transformações como Inlining, Loop Unrolling e eliminação de código morto.

## Exemplos de Análise

No **[documento](./doc.pdf)**, demonstro como funções recursivas e loops são simplificados pelo otimizador, reduzindo o número de blocos básicos e tornando o fluxo mais direto.

## Como Executar

```bash
# Gere os CFGs para qualquer arquivo C
./gen_cfg.sh seu_arquivo.c
```
