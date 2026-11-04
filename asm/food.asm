extern game_state_data

section .data
    rng_seed dd 123456789

section .text
    global food_spawn
    global food_check

lcg_random:
    mov eax, [rel rng_seed]
    imul eax, eax, 1103515245
    add eax, 12345
    mov [rel rng_seed], eax
    ret

food_spawn:
    lea rsi, [rel game_state_data]

.retry:
    call lcg_random ; resultado vem em eax
    xor edx, edx
    mov ecx, 32
    div ecx
    mov r8d, edx
    call lcg_random
    xor edx, edx
    mov ecx, 24
    div ecx
    mov r9d, edx
    mov ecx, [rsi + 3072] ; snake_length (uint32)
    lea rdi, [rsi]
    xor r10d, r10d

.check_loop:
    cmp r10d, ecx
    jge .valid_position
    lea r11, [r10*4]
    movsx eax, word [rdi + r11]       ; x do segmento
    movsx ebx, word [rdi + r11 + 2]   ; y do segmento
    cmp eax, r8d
    jne .next
    cmp ebx, r9d
    jne .next
    jmp .retry

.next:
    inc r10d
    jmp .check_loop

.valid_position:
    mov word [rsi + 3084], r8w
    mov word [rsi + 3086], r9w
    ret

food_check:
    lea rsi, [rel game_state_data]
    movsx eax, word [rsi + 0]
    movsx ebx, word [rsi + 2]
    movsx ecx, word [rsi + 3084]
    movsx edx, word [rsi + 3086]
    cmp eax, ecx
    jne .end
    cmp ebx, edx
    jne .end
    mov r8d, [rsi + 3072]
    cmp r8d, 768
    jge .end
    inc r8d
    mov [rsi + 3072], r8d
    call food_spawn

.end:
    ret
