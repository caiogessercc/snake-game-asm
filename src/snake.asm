%include "state.inc"

extern game_state_data

global snake_update

section .text

; Aplica a direção pedida e move a cobra uma célula.
snake_update:
    push rbx                            ; rbx pertence a quem chamou
    lea rsi, [rel game_state_data]
    mov eax, [rsi + game.next_dir]
    mov [rsi + game.direction], eax
    mov ecx, [rsi + game.length]
    cmp ecx, 1
    jle .move_head
    dec ecx                             ; índice da cauda

    ; Desloca da cauda para a cabeça; no sentido contrário,
    ; cada segmento sobrescreveria o próximo antes da cópia.
.shift_loop:
    mov ebx, [rsi + rcx * POSITION_SIZE - POSITION_SIZE]
    mov [rsi + rcx * POSITION_SIZE], ebx
    dec ecx
    jnz .shift_loop

.move_head:
    mov ax, [rsi + game.body]           ; x
    mov bx, [rsi + game.body + 2]       ; y
    mov ecx, [rsi + game.direction]
    cmp ecx, DIR_UP
    je .move_up
    cmp ecx, DIR_DOWN
    je .move_down
    cmp ecx, DIR_LEFT
    je .move_left
    cmp ecx, DIR_RIGHT
    je .move_right
    jmp .done

.move_up:
    dec bx                              ; y cresce para baixo na tela
    jmp .store_head

.move_down:
    inc bx
    jmp .store_head

.move_left:
    dec ax
    jmp .store_head

.move_right:
    inc ax

.store_head:
    mov [rsi + game.body], ax
    mov [rsi + game.body + 2], bx

.done:
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
