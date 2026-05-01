org 100h

jmp inicio

valor_a  dw 45    ; número 45, 16 bits
valor_b  dw 12    ; número 12, 16 bits
resultado dw 0    ; aquí se guardará el resultado
contador db 5     ; contador del bucle
mascara  db 0Fh   ; máscara binaria 00001111

inicio:

MOV ax, [valor_a]   ; AX = 45
MOV bx, [valor_b]   ; BX = 12
MOV cx, ax          ; CX = 45
MOV dx, bx          ; DX = 12
LEA si, [valor_a]   ; SI = dirección de valor_a (no el 45)
MOV ax, [si]        ; AX = 45 (acceso indirecto)
XCHG cx, dx         ; intercambia CX y DX
XCHG cx, dx         ; los regresa al estado original
PUSH ax             ; guarda AX en la pila
MOV ax, 0FFFFh      ; modifica AX temporalmente
POP ax              ; recupera AX = 45

MOV ax, [valor_a]    ; AX = 45
ADD ax, [valor_b]    ; AX = 45 + 12 = 57
MOV [resultado], ax  ; guarda 57 en memoria
MOV ax, [valor_b]    ; AX = 12
SUB ax, [valor_a]    ; AX = 12 - 45 = -33
MOV ax, [valor_a]    ; AX = 45
INC ax               ; AX = 46
DEC ax               ; AX = 45
MOV al, 10           ; AL = 10
MOV bl, 7            ; BL = 7
MUL bl               ; AX = 10 * 7 = 70
MOV ax, 100          ; AX = 100
MOV bl, 7            ; BL = 7
DIV bl               ; AL = 14 (cociente), AH = 2 (resto)

MOV al, 0B7h         ; AL = 10110111 en binario
AND al, [mascara]    ; AL AND 00001111 = 00000111 = 07h
MOV al, 0B7h         ; restaurar
OR  al, 0F0h         ; AL = 11110111 = F7h
MOV al, 0AAh         ; AL = 10101010
XOR al, 0FFh         ; AL = 01010101 = 55h
XOR bx, bx           ; BX = 0 (manera eficiente de poner a cero)
MOV al, 0B7h
TEST al, 01h         ; verifica si bit 0 está activo (no modifica AL)
MOV al, 08h          ; AL = 8
SHL al, 2            ; AL = 8 * 4 = 32
SHR al, 1            ; AL = 32 / 2 = 16

; --- If/Else ---
MOV ax, [valor_a]    ; AX = 45
CMP ax, [valor_b]    ; compara 45 con 12
JG .mayor            ; si 45 > 12, salta a .mayor
JE .igual            ; si fueran iguales, salta a .igual
XOR cx, cx           ; caso menor (no pasa aquí)
JMP .fin_cmp

.mayor:
  MOV cx, 1          ; CX = 1 indica que valor_a > valor_b
  JMP .fin_cmp

.igual:
  MOV cx, 2          ; CX = 2 indica igualdad

.fin_cmp:

; --- Bucle: suma 1+2+3+4+5 = 15 ---
XOR ax, ax           ; AX = 0 (acumulador)
MOV cx, 5            ; CX = 5 (contador)
MOV bx, 1            ; BX = 1 (primer valor a sumar)

.bucle_suma:
  ADD ax, bx         ; AX += BX
  INC bx             ; BX++ (siguiente número)
  LOOP .bucle_suma   ; decrementa CX, si CX≠0 repite

; Al terminar: AX = 15

INT 20h              ; termina el programa y vuelve a DOS