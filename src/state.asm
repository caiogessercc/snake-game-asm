%include "state.inc"

global game_state_data
global game_get_state, game_get_game_state, game_is_over, game_get_score

section .bss
    alignb 8
    game_state_data: resb game_size     ; tamanho calculado pelo struc

section .text

; retorna: rax ponteiro para o estado
game_get_state:
    lea rax, [rel game_state_data]
    ret

; retorna: eax STATE_*
game_get_game_state:
    mov eax, [rel game_state_data + game.state]
    ret

; retorna: eax 1 se o jogo acabou, senão 0
game_is_over:
    cmp dword [rel game_state_data + game.state], STATE_GAME_OVER
    sete al
    movzx eax, al
    ret

; retorna: eax pontuação
game_get_score:
    mov eax, [rel game_state_data + game.score]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
