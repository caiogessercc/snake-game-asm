%include "state.inc"
default rel

extern game_state_data
extern snake_update, collision_check, food_seed, food_spawn, food_check

global game_init, game_update, game_set_input

section .text

game_init:
    lea rsi, [game_state_data]
    mov dword [rsi + game.length], 1
    mov word [rsi + game.body], GRID_WIDTH / 2                  ; x
    mov word [rsi + game.body + POSITION_Y], GRID_HEIGHT / 2    ; y
    mov dword [rsi + game.direction], DIR_RIGHT
    mov dword [rsi + game.next_dir], DIR_RIGHT
    mov dword [rsi + game.score], 0
    mov dword [rsi + game.state], STATE_RUNNING
    call food_seed
    call food_spawn
    ret

; parâmetro: edi DIR_* ou INPUT_PAUSE
; A meia-volta é comparada com a direção já aplicada, e não com a pedida,
; para que duas teclas no mesmo tick não virem a cobra sobre si mesma.
game_set_input:
    cmp edi, INPUT_PAUSE
    je toggle_pause
    cmp edi, DIR_RIGHT
    ja .end                             ; sem sinal: também barra negativos
    mov eax, [game_state_data + game.direction]
    xor eax, 1                          ; oposto: up<->down (0,1), left<->right (2,3)
    cmp edi, eax
    je .end
    mov [game_state_data + game.next_dir], edi
.end:
    ret

; Alterna entre rodando e pausado.
toggle_pause:
    lea rsi, [game_state_data]
    cmp dword [rsi + game.state], STATE_GAME_OVER
    je .end
    xor dword [rsi + game.state], STATE_RUNNING ^ STATE_PAUSED
.end:
    ret

; mover, depois comer, depois validar a nova cabeça.
game_update:
    lea rsi, [game_state_data]
    cmp dword [rsi + game.state], STATE_RUNNING
    jne .end
    call snake_update
    call food_check
    call collision_check

.end:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
