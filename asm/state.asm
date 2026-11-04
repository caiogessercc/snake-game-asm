%define SNAKE_BODY_SIZE        (32 * 24 * 4) 
%define OFFSET_SNAKE_LENGTH    (SNAKE_BODY_SIZE)
%define OFFSET_CUR_DIRECTION   (OFFSET_SNAKE_LENGTH + 4)
%define OFFSET_NEXT_DIRECTION  (OFFSET_CUR_DIRECTION + 4)
%define OFFSET_FOOD_POSITION   (OFFSET_NEXT_DIRECTION + 4)
%define OFFSET_GAME_STATE      (OFFSET_FOOD_POSITION + 4)
%define OFFSET_SCORE           (OFFSET_GAME_STATE + 4)

section .bss
    global game_state_data
    align 8

    game_state_data:
        resb SNAKE_BODY_SIZE
        resd 1
        resd 1
        resd 1
        resw 2
        resw 1
        resd 1
        resd 1

section .text
    global game_get_state
    global game_get_game_state
    global game_is_over
    global game_get_score

game_get_state:
    lea rax, [rel game_state_data]
    ret

game_get_game_state:
    mov eax, [rel game_state_data + OFFSET_GAME_STATE]
    ret

game_is_over:
    call game_get_game_state
    cmp eax, 2
    sete al
    movzx eax, al
    ret

game_get_score:
    mov eax, [rel game_state_data + OFFSET_SCORE]
    ret
