# performance_test.py

def cpu_intensive_task(iterations):
    """Realiza uma tarefa intensiva em CPU para simular carga de trabalho."""
    result = 0
    for i in range(iterations):
        result += (i * i) ** 0.5

def main():
    """Função principal para executar o teste de performance."""
    iterations = 100_000_000
    
    print(f"Iniciando tarefa com {iterations} iterações...")
    cpu_intensive_task(iterations)
    print("Tarefa concluída.")

if __name__ == "__main__":
    main()