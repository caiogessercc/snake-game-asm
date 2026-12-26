%include "state.inc"
default rel

extern game_state_data

global snake_update, snake_grow, snake_occupies

section .rodata
    ; (dx, dy) de cada direção, na mesma ordem dos valores DIR_*
    direction_delta:
        dw  0, -1                       ; up (y cresce para baixo)
        dw  0,  1                       ; down
        dw -1,  0                       ; left
        dw  1,  0                       ; right

section .bss
    freed_cell: resd 1                  ; onde a cauda estava antes do último movimento

section .text

; Aplica a direção pedida e move a cobra uma célula.
snake_update:
    lea rsi, [game_state_data]
    mov eax, [rsi + game.next_dir]
    mov [rsi + game.direction], eax
    mov ecx, [rsi + game.length]
    mov eax, [rsi + rcx * POSITION_SIZE - POSITION_SIZE]
    mov [freed_cell], eax               ; salva a cauda antes que ela se mova
    dec ecx                             ; índice da cauda
    jz .move_head

    ; Desloca da cauda para a cabeça; no sentido contrário,
    ; cada segmento sobrescreveria o próximo antes da cópia.
.shift_loop:
    mov eax, [rsi + rcx * POSITION_SIZE - POSITION_SIZE]
    mov [rsi + rcx * POSITION_SIZE], eax
    dec ecx
    jnz .shift_loop

.move_head:
    lea rdx, [direction_delta]
    mov eax, [rsi + game.direction]
    mov cx, [rdx + rax * POSITION_SIZE]                 ; dx
    add [rsi + game.body], cx
    mov cx, [rdx + rax * POSITION_SIZE + POSITION_Y]    ; dy
    add [rsi + game.body + POSITION_Y], cx
    ret

; Cresce ocupando a célula que a cauda acabou de deixar.
; Chamar somente depois de snake_update, com length < SNAKE_MAX_LENGTH.
snake_grow:
    lea rsi, [game_state_data]
    mov ecx, [rsi + game.length]
    mov eax, [freed_cell]
    mov [rsi + rcx * POSITION_SIZE], eax
    inc dword [rsi + game.length]
    ret

; parâmetros: edi posição (x e y juntos), esi índice do primeiro segmento a testar
; retorna: eax 1 se algum segmento, daquele índice até a cauda, está na posição
snake_occupies:
    lea rdx, [game_state_data]
.next:
    cmp esi, [rdx + game.length]
    jae .free
    cmp [rdx + game.body + rsi * POSITION_SIZE], edi
    je .occupied
    inc esi
    jmp .next
.free:
    xor eax, eax
    ret
.occupied:
    mov eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
