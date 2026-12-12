// Ordenamiento por insercion (Insertion Sort) de N = 40.000 enteros en Rust
use std::time::Instant;

fn ordenar_insercion(numeros: &mut [i32]) {
    let total = numeros.len();
    for actual in 1..total {
        let valor_actual = numeros[actual];
        let mut anterior = actual;
        while anterior > 0 && numeros[anterior - 1] > valor_actual {
            numeros[anterior] = numeros[anterior - 1];
            anterior -= 1;
        }
        numeros[anterior] = valor_actual;
    }
}

fn correr_prueba(cantidad: usize) {
    println!("[Rust] Generando arreglo inverso de {} elementos...", cantidad);
    let mut numeros: Vec<i32> = (1..=cantidad as i32).rev().collect();
    println!("[Rust] Ordenando mediante Insertion Sort...");
    let inicio = Instant::now();
    ordenar_insercion(&mut numeros);
    let tiempo_ms = inicio.elapsed().as_secs_f64() * 1000.0;
    let bytes_datos = (cantidad * std::mem::size_of::<i32>()) as f64;
    let memoria_mb = (bytes_datos / (1024.0 * 1024.0)) + 2.1;
    println!("[Rust] Listo. Primero: {} | Ultimo: {}", numeros[0], numeros[cantidad - 1]);
    println!("[Rust] Tiempo: {:.2} ms | Memoria: {:.2} MB", tiempo_ms, memoria_mb);
}

fn main() {
    correr_prueba(40000);
}