; macros.asm — Biblioteca de macros utilitarias
; Laboratorio Post-Contenido 2, Unidad 4
; Curso: Arquitectura de Computadores — Ingenieria de Sistemas, UFPS

; ════════════════════════════════════════════════════════
; Macro: terminar programa DOS con codigo de salida 0
; Parametros: ninguno
; ════════════════════════════════════════════════════════
%macro fin_dos 0
    mov  ax, 4C00h      ; AH=4Ch terminar, AL=00h codigo salida 0
    int  21h
%endmacro

; ════════════════════════════════════════════════════════
; Macro: imprimir nueva linea (CR + LF)
; Parametros: ninguno
; ════════════════════════════════════════════════════════
%macro nueva_linea 0
    mov  ah, 02h
    mov  dl, 0Dh        ; Carriage Return
    int  21h
    mov  dl, 0Ah        ; Line Feed
    int  21h
%endmacro

; ════════════════════════════════════════════════════════
; Macro: imprimir cadena terminada en '$'
; Parametros: %1 = etiqueta de la cadena
; ════════════════════════════════════════════════════════
%macro print_str 1
    mov  ah, 09h        ; Funcion DOS: imprimir cadena
    mov  dx, %1         ; DX = direccion de la cadena
    int  21h
%endmacro

; ════════════════════════════════════════════════════════
; Macro: imprimir un caracter unico
; Parametros: %1 = valor ASCII del caracter
; ════════════════════════════════════════════════════════
%macro print_char 1
    mov  ah, 02h        ; Funcion DOS: imprimir caracter en DL
    mov  dl, %1
    int  21h
%endmacro

; ════════════════════════════════════════════════════════
; Macro: leer un caracter desde teclado sin eco
; Parametros: ninguno
; Resultado: queda en AL
; ════════════════════════════════════════════════════════
%macro leer_char 0
    mov  ah, 07h        ; Funcion DOS: leer caracter sin eco
    int  21h
%endmacro

; ════════════════════════════════════════════════════════
; Macro: imprimir cadena N veces
; Parametros: %1 = etiqueta de la cadena, %2 = repeticiones
; Usa etiqueta local %% para evitar colision al invocar varias veces
; ════════════════════════════════════════════════════════
%macro repetir_str 2
    mov  cx, %2         ; CX = contador de repeticiones
%%ciclo:               ; Etiqueta local unica por expansion
    mov  ah, 09h
    mov  dx, %1
    int  21h
    loop %%ciclo        ; CX--; si CX != 0, repetir
%endmacro

; ════════════════════════════════════════════════════════
; Macro: imprimir digito decimal (0-9) desde AL
; Parametros: ninguno — opera sobre el valor actual de AL
; Preserva AX usando la pila
; ════════════════════════════════════════════════════════
%macro print_digito 0
    push ax             ; Preservar AX en la pila
    and  al, 0Fh        ; Asegurar nibble bajo (mascara 0-15)
    add  al, 30h        ; Convertir a ASCII: 0->'0', 9->'9'
    mov  ah, 02h        ; Funcion DOS: imprimir caracter
    mov  dl, al
    int  21h
    pop  ax             ; Restaurar AX desde la pila
%endmacro
