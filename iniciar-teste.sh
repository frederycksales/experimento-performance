#!/bin/bash

# Garante que o script execute a partir do seu próprio diretório.
cd "$(dirname "$0")"

# Aborta o script em caso de erro.
set -e

echo "--- Construindo imagens de teste..."
docker build -f py3.9/Dockerfile -t python-perf-test:3.9 . > /dev/null
docker build -f py3.12/Dockerfile -t python-perf-test:3.12 . > /dev/null

echo "--- Executando benchmarks ---"

echo ""
echo "--> Testando Python 3.9..."
time docker run --rm python-perf-test:3.9

echo ""
echo "--> Testando Python 3.12..."
time docker run --rm python-perf-test:3.12
echo ""
