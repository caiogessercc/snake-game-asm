%include "state.inc"
default rel

extern game_state_data

global collision_check

section .text

collision_check:
    lea rsi, [game_state_data]
    movsx eax, word [rsi + game.body]               ; x da cabeça
    movsx edx, word [rsi + game.body + POSITION_Y]  ; y da cabeça
    test eax, eax
    jl .game_over
    cmp eax, GRID_WIDTH
    jge .game_over
    test edx, edx
    jl .game_over
    cmp edx, GRID_HEIGHT
    jge .game_over
    mov ecx, [rsi + game.length]
    cmp ecx, 1
    jle .no_collision
    mov r8d, 1                                      ; começa depois da cabeça

.self_collision_loop:
    movsx r10d, word [rsi + r8 * POSITION_SIZE]
    movsx r11d, word [rsi + r8 * POSITION_SIZE + POSITION_Y]
    cmp r10d, eax
    jne .next
    cmp r11d, edx
    jne .next
    jmp .game_over

.next:
    inc r8d
    cmp r8d, ecx
    jl .self_collision_loop

.no_collision:
    ret

.game_over:
    mov dword [rsi + game.state], STATE_GAME_OVER
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
