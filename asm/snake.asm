extern game_state_data

section .text
    global snake_update

snake_update:
    lea rsi, [rel game_state_data]
    mov eax, [rsi + 3080]
    mov [rsi + 3076], eax
    mov ecx, [rsi + 3072]
    cmp ecx, 1
    jle .skip_shift
    lea rdi, [rsi]
    dec ecx

.shift_loop:
    mov eax, ecx
    mov edx, eax
    dec edx
    lea r8, [rax*4]
    lea r9, [rdx*4]
    mov ebx, [rdi + r9]
    mov [rdi + r8], ebx
    dec ecx
    cmp ecx, 0
    jg .shift_loop

.skip_shift:
    mov ax, [rsi + 0] ; head.x
    mov bx, [rsi + 2] ; head.y
    mov ecx, [rsi + 3076]
    cmp ecx, 0
    je .move_up
    cmp ecx, 1
    je .move_down
    cmp ecx, 2
    je .move_left
    cmp ecx, 3
    je .move_right
    jmp .done

.move_up:
    dec bx
    jmp .store_head

.move_down:
    inc bx
    jmp .store_head

.move_left:
    dec ax
    jmp .store_head

.move_right:
    inc ax
    jmp .store_head

.store_head:
    mov [rsi + 0], ax
    mov [rsi + 2], bx

.done:
    ret
