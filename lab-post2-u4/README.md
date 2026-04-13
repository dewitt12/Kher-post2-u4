# apellido-post2-u4

## Descripción

Laboratorio Post-Contenido 2 de la Unidad 4 — **Lenguaje Ensamblador**.  
Programa funcional en NASM para entorno DOS de 16 bits, implementado en el marco del curso de Arquitectura de Computadores de la Universidad Francisco de Paula Santander (UFPS).

El programa demuestra:
- Definición y uso de macros con parámetros (`%macro`, `%endmacro`, `%1`, `%2`)
- Etiquetas locales dentro de macros (`%%`) para evitar colisiones
- Separación modular: biblioteca de macros en `macros.asm` incluida con `%include`
- Bucle acumulador con `LOOP` en el procedimiento `sumar_serie`
- Condicionales con `CMP`, `JE`, `JG` y `JMP` en el procedimiento `comparar_e_imprimir`
- Uso de `CALL` y `RET` para invocar procedimientos
- Preservación de registros con `PUSH`/`POP`

---

## Prerrequisitos

| Herramienta | Versión mínima | Descarga |
|---|---|---|
| DOSBox-X | cualquiera | https://dosbox-x.com |
| NASM | 2.14 | https://www.nasm.us |

Los archivos fuente `.asm` deben guardarse con codificación **ASCII sin BOM**.  
`macros.asm` y `prog2.asm` deben estar en la **misma carpeta**.

---

## Estructura del repositorio

```
apellido-post2-u4/
├── nasm.exe          # Ejecutable de NASM
├── macros.asm        # Biblioteca de macros utilitarias
├── prog2.asm         # Programa principal
├── README.md         # Este archivo
└── capturas/
    ├── compilacion.png   # Compilación exitosa sin errores
    ├── ejecucion.png     # Salida completa en DOSBox
    └── listado.png       # Archivo .lst con expansiones de macros
```

---

## Compilación y ejecución

### 1. Montar la carpeta en DOSBox-X

```dosbox
Z:\> mount C C:\doswork
Z:\> C:
```

### 2. Compilar (genera `prog2.com`)

```dosbox
C:\> nasm -f bin prog2.asm -o prog2.com
```

### 3. Ejecutar

```dosbox
C:\> prog2.com
```

### 4. Generar listado de expansión de macros (Checkpoint 1)

```dosbox
C:\> nasm -f bin prog2.asm -o prog2.com -l prog2.lst
```

Abrir `prog2.lst` en un editor de texto para verificar la expansión de cada macro.

### Salida esperada

```
=== Macros y Control de Flujo ===
[Linea A] Primera impresion
[Linea A] Primera impresion
[Linea A] Primera impresion
[Linea B] Segunda impresion
[Linea B] Segunda impresion
----------------------------------------
Suma 1+2+3 = 6
----------------------------------------
El valor mayor es: 9
Los valores son iguales.
----------------------------------------
Fin del programa.
```

---

## Descripción del código

### `macros.asm` — Biblioteca de macros

| Macro | Parámetros | Descripción |
|---|---|---|
| `fin_dos` | ninguno | Termina el programa con `INT 21h / AX=4C00h` |
| `nueva_linea` | ninguno | Imprime CR + LF con `INT 21h / AH=02h` |
| `print_str` | `%1` = etiqueta | Imprime cadena terminada en `$` con `INT 21h / AH=09h` |
| `print_char` | `%1` = carácter | Imprime un carácter con `INT 21h / AH=02h` |
| `leer_char` | ninguno | Lee un carácter sin eco con `INT 21h / AH=07h` |
| `repetir_str` | `%1` = etiqueta, `%2` = N | Imprime la cadena N veces usando `LOOP` con etiqueta local `%%ciclo` |
| `print_digito` | ninguno | Imprime nibble bajo de AL como dígito ASCII; preserva AX con `PUSH`/`POP` |

### `prog2.asm` — Programa principal

**`sumar_serie`**: calcula 1+2+...+N con `LOOP`. Recibe N en `CX`, retorna resultado en `AX`. Preserva `CX` con `PUSH`/`POP`.

**`comparar_e_imprimir`**: compara `AX` y `BX` con `CMP`. Usa `JE` para igualdad y `JG` para mayor. Guarda `AX` en variable temporal `tmp_ax` para accederlo después de la comparación.

---

## Historial de commits recomendado

```bash
git add README.md
git commit -m "Agregar README con descripcion y prerrequisitos del laboratorio"

git add macros.asm
git commit -m "Implementar biblioteca de macros utilitarias con parametros y etiquetas locales"

git add prog2.asm capturas/
git commit -m "Agregar programa integrador con sumar_serie, comparar_e_imprimir y capturas"

git push origin main
```
