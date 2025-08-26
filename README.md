# Experimento: Benchmark de Performance (Python 3.9 vs 3.12)

Este diretório contém um experimento prático para comparar a performance de uma tarefa CPU-bound entre o Python 3.9 e o Python 3.12.

## Pré-requisitos

-   Docker instalado e em execução.

## Como Executar

Para rodar o benchmark, execute o script `iniciar-teste.sh` a partir deste diretório:

```sh
./iniciar-teste.sh
```

## O que o script faz?

O script `iniciar-teste.sh` irá automatizar os seguintes passos:

1.  **Construir as Imagens:** Ele criará duas imagens Docker, uma para cada versão do Python (`python-perf-test:3.9` e `python-perf-test:3.12`), usando os `Dockerfiles` presentes nas pastas `py3.9/` and `py3.12/`.
2.  **Executar os Testes:** Em seguida, ele executará um contêiner para cada imagem e usará o comando `time` para medir o tempo total de execução do script `performance_test.py` em cada versão.
3.  **Exibir Resultados:** Os tempos de execução serão impressos no terminal ao final do processo.

## Estrutura

-   `iniciar-teste.sh`: Script principal para orquestrar o benchmark.
-   `performance_test.py`: Script Python com a tarefa CPU-bound a ser testada.
-   `py3.9/Dockerfile`: Dockerfile para o ambiente Python 3.9.
-   `py3.12/Dockerfile`: Dockerfile para o ambiente Python 3.12.
