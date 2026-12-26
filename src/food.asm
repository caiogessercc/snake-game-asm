%include "state.inc"
default rel

extern game_state_data
extern snake_grow, snake_occupies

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
    push rbx                            ; ebx guarda a posição sorteada

.retry:
    call lcg_random
    xor edx, edx
    mov ecx, GRID_WIDTH
    div ecx
    mov ebx, edx                        ; x na metade baixa
    call lcg_random
    xor edx, edx
    mov ecx, GRID_HEIGHT
    div ecx
    shl edx, 16
    or ebx, edx                         ; y na metade alta

    mov edi, ebx
    xor esi, esi                        ; testa desde a cabeça
    call snake_occupies
    test eax, eax
    jnz .retry

    mov [game_state_data + game.food], ebx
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
