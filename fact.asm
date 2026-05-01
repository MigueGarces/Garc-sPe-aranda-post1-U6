org 100h

jmp inicio

valor_a  dw 45
valor_b  dw 12
resultado dw 0
contador db 5
mascara  db 0Fh

inicio:

; BLOQUE 1: Transferencia de datos
    MOV ax, [valor_a]
    MOV bx, [valor_b]
    MOV cx, ax
    MOV dx, bx
    LEA si, [valor_a]
    MOV ax, [si]
    XCHG cx, dx
    XCHG cx, dx
    PUSH ax
    MOV ax, 0FFFFh
    POP ax

; BLOQUE 2: Aritmetica
    MOV ax, [valor_a]
    ADD ax, [valor_b]
    MOV [resultado], ax
    MOV ax, [valor_b]
    SUB ax, [valor_a]
    MOV ax, [valor_a]
    INC ax
    DEC ax
    MOV al, 10
    MOV bl, 7
    MUL bl
    MOV ax, 100
    MOV bl, 7
    DIV bl

; BLOQUE 3: Logica
    MOV al, 0B7h
    AND al, [mascara]
    MOV al, 0B7h
    OR  al, 0F0h
    MOV al, 0AAh
    XOR al, 0FFh
    XOR bx, bx
    MOV al, 0B7h
    TEST al, 01h
    MOV al, 08h
    SHL al, 2
    SHR al, 1

; BLOQUE 4: Control de flujo
    MOV ax, [valor_a]
    CMP ax, [valor_b]
    JG .mayor
    JE .igual
    XOR cx, cx
    JMP .fin_cmp

.mayor:
    MOV cx, 1
    JMP .fin_cmp

.igual:
    MOV cx, 2

.fin_cmp:

; BUCLE FACTORIAL: 5! = 1x2x3x4x5 = 120
    MOV ax, 1          ; AX = 1 (acumulador empieza en 1)
    MOV cx, 5          ; CX = 5 (contador, 5 iteraciones)
    MOV bx, 1          ; BX = 1 (primer factor)

.bucle_factorial:
    MUL bx             ; AX = AX * BX
    INC bx             ; BX++ (siguiente factor)
    LOOP .bucle_factorial

    ; Al terminar: AX = 120 = 0078h

    INT 20h