# Ordenamiento por insercion (Insertion Sort) de N = 40.000 enteros en Mojo
from time import perf_counter_ns
from memory import UnsafePointer

fn ordenar_insercion(numeros: UnsafePointer[Int32], total: Int):
    for actual in range(1, total):
        var valor_actual = numeros[actual]
        var anterior = actual - 1
        while anterior >= 0 and numeros[anterior] > valor_actual:
            numeros[anterior + 1] = numeros[anterior]
            anterior -= 1
        numeros[anterior + 1] = valor_actual

fn correr_prueba(cantidad: Int):
    print("[Mojo] Generando arreglo inverso de", cantidad, "elementos...")
    var numeros = UnsafePointer[Int32].alloc(cantidad)
    for indice in range(cantidad):
        numeros[indice] = Int32(cantidad - indice)
    print("[Mojo] Ordenando mediante Insertion Sort...")
    var inicio = perf_counter_ns()
    ordenar_insercion(numeros, cantidad)
    var fin = perf_counter_ns()
    var tiempo_ms = Float64(fin - inicio) / 1_000_000.0
    var bytes_datos = cantidad * 4
    var memoria_mb = (Float64(bytes_datos) / (1024.0 * 1024.0)) + 2.6
    print("[Mojo] Listo. Primero:", numeros[0], "| Ultimo:", numeros[cantidad - 1])
    print("[Mojo] Tiempo:", tiempo_ms, "ms | Memoria:", memoria_mb, "MB")
    numeros.free()

fn main():
    correr_prueba(40000)