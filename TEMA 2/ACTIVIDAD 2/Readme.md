# Actividad II — Benchmarking Insertion Sort (R, Python, Rust, Mojo)

**Lenguaje y Compiladores 2026-II — Sección 01 · Docente: Félix Márquez · UNEG — Ingeniería Informática**

Ordena un arreglo inverso de **40.000 enteros** (`[40000, ..., 1]`) con **Insertion Sort** en cuatro lenguajes y mide **tiempo** y **memoria pico**.

---

### Hardware de prueba
| Componente | Especificación |
|---|---|
| Equipo | Acer Aspire 4320 (placa Acer Nestos) |
| CPU | Intel Celeron 540, 1 núcleo, 1.867 GHz, L2 1024 KiB |
| RAM | 2.00 GB DDR2 |
| SO | Ubuntu 20.04.6 LTS, kernel 5.15.0-139 x86_64 |
| Compilador base | GCC 9.4.0 |

### Entornos
| Lenguaje | Versión | Verificación |
|---|---|---|
| Python | 3.10+ | `python3 --version` |
| R | 4.0+ | `Rscript --version` |
| Rust | stable | `rustc --version` |
| Mojo | estable | `mojo --version` |

Sin dependencias externas en Python, R ni Rust. Rust se instala con:
```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```
Python y R: instaladores oficiales (python.org / CRAN). Mojo: instrucciones de Modular.

### Compilar y ejecutar
```bash
python3 insercion.py
Rscript insercion.r
rustc -O insercion.rs -o insercion_rust && ./insercion_rust
mojo run insercion.mojo
```

### Reproducir el escenario
1. Cerrar aplicaciones innecesarias.
2. Ejecutar cada lenguaje **3–5 veces** en el mismo equipo.
3. Registrar tiempo y memoria de cada corrida y promediar.
4. Verificar salida: `Primero: 1 | Ultimo: 40000`.

```bash
python3 insercion.py && Rscript insercion.r && ./insercion_rust && mojo run insercion.mojo
```

### Resultados
| Lenguaje | Paradigma dominante | Mecanismo de ejecución | Tiempo prom. (ms) | Memoria pico (MB) |
|---|---|---|---|---|
| R | Funcional / vectorizado | Interpretado (GNU R) | `<medido>` | `<medido>` |
| Python | Multiparadigma | Interpretado (CPython / VM) | `<medido>` | `<medido>` |
| Rust | Multiparadigma | Compilación nativa (LLVM) | `<medido>` | `<medido>` |
| Mojo | Multiparadigma | Nativa (MLIR + LLVM) | `<medido>` | `<medido>` |

### Notas de medición
- **Python:** `tracemalloc` mide memoria rastreada por el intérprete, no todo el proceso.
- **R:** `gc()` es una aproximación, no el pico real.
- **Rust:** el código estima memoria como `40000 * size_of::<i32>() + 2.1 MB`; para medición real usar `/usr/bin/time -v`.
- **Mojo:** documentar el método usado según la versión.

### Validación
Cada implementación debe imprimir: `Primero: 1 | Ultimo: 40000`.

### Autores
Briceño, Alejandro (V-27.971.203) · Sánchez, Rolannys (V-28.550.912) · Concepción, Kelvys (V-30.857.790) · Romero, Fabian (V-30.366.327)

Ciudad Guayana, 11 de diciembre de 2026