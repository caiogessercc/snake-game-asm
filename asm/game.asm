extern game_state_data
extern snake_update
extern collision_check
extern food_spawn
extern food_check

section .text
    global game_init
    global game_update
    global game_set_input

game_init:
    lea rsi, [rel game_state_data]
    mov dword [rsi + 3072], 1
    mov word [rsi + 0], 16
    mov word [rsi + 2], 12
    mov dword [rsi + 3076], 3
    mov dword [rsi + 3080], 3
    mov dword [rsi + 3100], 0
    mov dword [rsi + 3096], 0
    call food_spawn
    ret

game_set_input:
    lea rsi, [rel game_state_data]
    cmp edi, 0
    jl .end
    cmp edi, 3
    jg .end
    mov eax, [rsi + 3076]
    cmp eax, 0
    jne .check_down
    cmp edi, 1
    je .end

.check_down:
    cmp eax, 1
    jne .check_left
    cmp edi, 0
    je .end

.check_left:
    cmp eax, 2
    jne .check_right
    cmp edi, 3
    je .end

.check_right:
    cmp eax, 3
    jne .set_input
    cmp edi, 2
    je .end

.set_input:
    mov [rsi + 3080], edi

.end:
    ret

game_update:
    lea rsi, [rel game_state_data]
    mov eax, [rsi + 3096]
    cmp eax, 2
    je .end
    call snake_update
    call food_check
    call collision_check

.end:
    ret
