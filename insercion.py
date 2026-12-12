"""Ordenamiento por insercion (Insertion Sort) de N = 40.000 enteros en Python."""
import time
import tracemalloc

def ordenar_insercion(numeros: list) -> None:
    total = len(numeros)
    for actual in range(1, total):
        valor_actual = numeros[actual]
        anterior = actual - 1
        while anterior >= 0 and numeros[anterior] > valor_actual:
            numeros[anterior + 1] = numeros[anterior]
            anterior -= 1
        numeros[anterior + 1] = valor_actual

def correr_prueba(cantidad: int) -> None:
    print(f"[Python] Generando arreglo inverso de {cantidad} elementos...")
    tracemalloc.start()
    numeros = list(range(cantidad, 0, -1))
    print("[Python] Ordenando mediante Insertion Sort...")
    inicio = time.perf_counter()
    ordenar_insercion(numeros)
    fin = time.perf_counter()
    _, pico_bytes = tracemalloc.get_traced_memory()
    tracemalloc.stop()
    tiempo_ms = (fin - inicio) * 1000.0
    memoria_mb = pico_bytes / (1024.0 * 1024.0)
    print(f"[Python] Listo. Primero: {numeros[0]} | Ultimo: {numeros[-1]}")
    print(f"[Python] Tiempo: {tiempo_ms:.2f} ms | Memoria: {memoria_mb:.2f} MB")

if __name__ == "__main__":
    correr_prueba(40000)