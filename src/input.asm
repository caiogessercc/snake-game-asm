%include "state.inc"
%include "sdl.inc"
default rel

extern game_set_input
extern SDL_PollEvent

global input_handle_events

section .rodata
    align 4
    ; pares (tecla, comando do jogo)
    key_bindings:
        dd SDLK_UP,     DIR_UP
        dd SDLK_DOWN,   DIR_DOWN
        dd SDLK_LEFT,   DIR_LEFT
        dd SDLK_RIGHT,  DIR_RIGHT
        dd SDLK_p,      INPUT_PAUSE
    KEY_BINDING_COUNT equ ($ - key_bindings) / 8

section .text

; bool input_handle_events(void)
; Consome os eventos pendentes. Retorna 0 se o jogador pediu para sair.
input_handle_events:
    push rbx                            ; rbx = continuar rodando
    sub rsp, 64                         ; SDL_Event (56 bytes), pilha alinhada
    mov ebx, 1

.next_event:
    mov rdi, rsp
    call SDL_PollEvent wrt ..plt
    test eax, eax
    jz .done                            ; fila vazia

    cmp dword [rsp], SDL_QUIT
    je .quit
    cmp dword [rsp], SDL_KEYDOWN
    jne .next_event

    mov edi, [rsp + SDL_EVENT_KEY_SYM]
    call handle_key
    test eax, eax
    jnz .next_event

.quit:
    xor ebx, ebx
    jmp .next_event                     ; ainda esvazia o resto da fila

.done:
    mov eax, ebx
    add rsp, 64
    pop rbx
    ret

; edi = tecla. Retorna eax 0 se a tecla pede para sair, senão 1.
handle_key:
    cmp edi, SDLK_ESCAPE
    je .quit

    lea rax, [key_bindings]
    mov ecx, KEY_BINDING_COUNT

.search:                                ; busca linear: são só 5 teclas
    cmp edi, [rax]
    je .found
    add rax, 8
    dec ecx
    jnz .search
    jmp .keep_running                   ; tecla sem função

.found:
    mov edi, [rax + 4]
    sub rsp, 8                          ; alinha a pilha
    call game_set_input
    add rsp, 8

.keep_running:
    mov eax, 1
    ret

.quit:
    xor eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
