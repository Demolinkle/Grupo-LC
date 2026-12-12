# Ordenamiento por insercion (Insertion Sort) de N = 40.000 enteros en R
ordenar_insercion <- function(lista) {
  total <- length(lista)
  for (actual in 2:total) {
    valor_actual <- lista[actual]
    anterior <- actual - 1L
    while (anterior >= 1L && lista[anterior] > valor_actual) {
      lista[anterior + 1L] <- lista[anterior]
      anterior <- anterior - 1L
    }
    lista[anterior + 1L] <- valor_actual
  }
  return(lista)
}

correr_prueba <- function(cantidad) {
  cat(sprintf("[R] Generando arreglo inverso de %d elementos...\n", cantidad))
  gc(verbose = FALSE)
  numeros <- as.integer(seq(cantidad, 1L, by = -1L))
  cat("[R] Ordenando mediante Insertion Sort...\n")
  inicio <- proc.time()
  numeros <- ordenar_insercion(numeros)
  duracion <- proc.time() - inicio
  tiempo_ms <- duracion[["elapsed"]] * 1000
  info_mem <- gc()
  memoria_mb <- sum(info_mem[, 2])
  cat(sprintf("[R] Listo. Primero: %d | Ultimo: %d\n", numeros[1], numeros[cantidad]))
  cat(sprintf("[R] Tiempo: %.2f ms | Memoria: %.2f MB\n", tiempo_ms, memoria_mb))
}

correr_prueba(40000L)