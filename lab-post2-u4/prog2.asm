; prog2.asm — Laboratorio Post-Contenido 2, Unidad 4
; Formato: .COM
; Compilar: nasm -f bin prog2.asm -o prog2.com

org 100h

%include "macros.asm"

main:
    print_str titulo

    repetir_str linea_a, 3
    repetir_str linea_b, 2

    print_str separador

    ; Suma 1+2+3 = 6
    mov  cx, 3
    call sumar_serie
    print_str msg_suma
    print_digito
    nueva_linea

    print_str separador

    ; Comparar 9 vs 4
    mov  ax, 9
    mov  bx, 4
    call comparar_e_imprimir

    ; Comparar 5 vs 5
    mov  ax, 5
    mov  bx, 5
    call comparar_e_imprimir

    print_str separador
    print_str msg_fin
    fin_dos

; ════════════════════════════════════════════════════════
; PROCEDIMIENTO: sumar_serie
; Entrada: CX = N  |  Salida: AX = suma 1+2+...+N
; ════════════════════════════════════════════════════════
sumar_serie:
    push cx
    xor  ax, ax         ; AX = 0 (acumulador)
.paso:
    add  ax, cx         ; AX += CX
    loop .paso          ; CX--; repetir si CX != 0
    pop  cx
    ret

; ════════════════════════════════════════════════════════
; PROCEDIMIENTO: comparar_e_imprimir
; Entrada: AX = valor1, BX = valor2
; Imprime el mayor o mensaje de igualdad
; ════════════════════════════════════════════════════════
comparar_e_imprimir:
    ; Guardar AX en variable temporal antes de comparar
    mov  [tmp_ax], ax

    cmp  ax, bx             ; Actualiza flags: AX - BX
    je   .son_iguales       ; ZF=1 → iguales
    jg   .ax_mayor          ; SF=OF y ZF=0 → AX > BX

    ; Caso: BX es mayor
    print_str msg_mayor
    mov  al, bl             ; AL = BX
    print_digito
    nueva_linea
    jmp  .fin_comp

.ax_mayor:
    ; Caso: AX es mayor — leer desde variable temporal
    print_str msg_mayor
    mov  al, [tmp_ax]       ; AL = AX original guardado
    print_digito
    nueva_linea
    jmp  .fin_comp

.son_iguales:
    print_str msg_iguales

.fin_comp:
    ret

; ════════════════════════════════════════════════════════
; DATOS
; ════════════════════════════════════════════════════════
titulo      db "=== Macros y Control de Flujo ===", 0Dh, 0Ah, 24h
separador   db "----------------------------------------", 0Dh, 0Ah, 24h
linea_a     db "[Linea A] Primera impresion", 0Dh, 0Ah, 24h
linea_b     db "[Linea B] Segunda impresion", 0Dh, 0Ah, 24h
msg_suma    db "Suma 1+2+3 = ", 24h
msg_mayor   db "El valor mayor es: ", 24h
msg_iguales db "Los valores son iguales.", 0Dh, 0Ah, 24h
msg_fin     db "Fin del programa.", 0Dh, 0Ah, 24h

; Variable temporal para preservar AX en comparar_e_imprimir
tmp_ax      dw  0
