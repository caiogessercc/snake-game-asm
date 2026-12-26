%include "state.inc"

extern game_state_data

section .data
    rng_seed dd 123456789

section .text
    global food_spawn
    global food_check

lcg_random:
    mov eax, [rel rng_seed]
    imul eax, eax, 1103515245
    add eax, 12345
    mov [rel rng_seed], eax
    ret

; Sorteia até achar uma célula livre.
; a cobra não ocupa o tabuleiro inteiro (senão não termina).
food_spawn:
    push rbx
    lea rsi, [rel game_state_data]

.retry:
    call lcg_random
    xor edx, edx
    mov ecx, GRID_WIDTH
    div ecx
    mov r8d, edx                        ; x = resto
    call lcg_random
    xor edx, edx
    mov ecx, GRID_HEIGHT
    div ecx
    mov r9d, edx                        ; y = resto
    mov ecx, [rsi + game.length]
    xor r10d, r10d

    ; Busca linear: o corpo não está ordenado.
.check_loop:
    cmp r10d, ecx
    jge .valid_position
    movsx eax, word [rsi + r10 * POSITION_SIZE]
    movsx ebx, word [rsi + r10 * POSITION_SIZE + 2]
    cmp eax, r8d
    jne .next
    cmp ebx, r9d
    jne .next
    jmp .retry

.next:
    inc r10d
    jmp .check_loop

.valid_position:
    mov word [rsi + game.food], r8w
    mov word [rsi + game.food + 2], r9w
    pop rbx
    ret

food_check:
    lea rsi, [rel game_state_data]
    movsx eax, word [rsi + 0]
    movsx ebx, word [rsi + 2]
    movsx ecx, word [rsi + 3084]
    movsx edx, word [rsi + 3086]
    cmp eax, ecx
    jne .end
    cmp ebx, edx
    jne .end
    mov r8d, [rsi + 3072]
    cmp r8d, 768
    jge .end
    inc r8d
    mov [rsi + 3072], r8d
    call food_spawn

.end:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
