%include "state.inc"
default rel

extern game_state_data
extern snake_occupies

global collision_check

section .text

; Encerra o jogo se a cabeça saiu do tabuleiro ou está sobre o corpo.
collision_check:
    mov edi, [game_state_data + game.body]
    cmp di, GRID_WIDTH                  ; sem sinal: x = -1 vira 65535
    jae .game_over
    mov eax, edi
    shr eax, 16                         ; y
    cmp eax, GRID_HEIGHT
    jae .game_over

    mov esi, 1                          ; pula a própria cabeça
    call snake_occupies
    test eax, eax
    jnz .game_over
    ret

.game_over:
    mov dword [game_state_data + game.state], STATE_GAME_OVER
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
