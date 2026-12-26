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
    lea rsi, [game_state_data]
    cmp edi, DIR_UP
    jl .end
    cmp edi, DIR_RIGHT
    jg .end
    mov eax, [rsi + game.direction]
    cmp eax, DIR_UP
    jne .check_down
    cmp edi, DIR_DOWN
    je .end

.check_down:
    cmp eax, DIR_DOWN
    jne .check_left
    cmp edi, DIR_UP
    je .end

.check_left:
    cmp eax, DIR_LEFT
    jne .check_right
    cmp edi, DIR_RIGHT
    je .end

.check_right:
    cmp eax, DIR_RIGHT
    jne .set_input
    cmp edi, DIR_LEFT
    je .end

.set_input:
    mov [rsi + game.next_dir], edi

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
