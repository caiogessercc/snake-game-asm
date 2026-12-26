%include "state.inc"
default rel

extern game_state_data
extern snake_grow

section .data
    rng_seed dd 123456789

section .text
    global food_spawn
    global food_check
    global food_seed

; Usa o contador de ciclos da CPU para variar a sequência a cada partida.
food_seed:
    rdtsc
    mov [rng_seed], eax
    ret

; Gerador congruencial linear (módulo 2^32).
; retorna: eax os 16 bits altos: os baixos se repetem em ciclos curtos.
lcg_random:
    mov eax, [rng_seed]
    imul eax, eax, 1103515245
    add eax, 12345
    mov [rng_seed], eax                 ; o estado guarda os 32 bits
    shr eax, 16
    ret

; Sorteia até achar uma célula livre.
; Pré-condição: a cobra não ocupa o tabuleiro inteiro (senão não termina).
food_spawn:
    push rbx
    lea rsi, [game_state_data]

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
    movsx ebx, word [rsi + r10 * POSITION_SIZE + POSITION_Y]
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
    mov word [rsi + game.food + POSITION_Y], r9w
    pop rbx
    ret

; Verifica se a cobra comeu a comida, e se sim, pontua, cresce e sorteia outra.
food_check:
    lea rsi, [game_state_data]
    mov eax, [rsi + game.body]          ; x e y comparados de uma só vez
    cmp eax, [rsi + game.food]
    jne .end
    inc dword [rsi + game.score]
    call snake_grow
    cmp dword [rsi + game.length], SNAKE_MAX_LENGTH
    je .board_full
    call food_spawn
    ret

.board_full:                            ; sem célula livre: fim de jogo (vitória)
    mov dword [rsi + game.state], STATE_GAME_OVER

.end:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
