extern game_state_data

section .text
    global collision_check

collision_check:
    lea rsi, [rel game_state_data]
    movsx eax, word [rsi + 0]
    movsx edx, word [rsi + 2]
    test eax, eax
    jl .game_over
    cmp eax, 32
    jge .game_over
    test edx, edx
    jl .game_over
    cmp edx, 24
    jge .game_over
    mov ecx, [rsi + 3072]
    cmp ecx, 1
    jle .no_collision
    lea rdi, [rsi]
    mov r8d, 1

.self_collision_loop:
    lea r9, [r8*4]
    movsx r10d, word [rdi + r9]
    movsx r11d, word [rdi + r9 + 2]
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
    mov dword [rsi + 3096], 2
    ret
