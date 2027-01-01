%include "view.inc"
%include "sdl.inc"
default rel

%define TICK_INTERVAL_MS  100         ; um passo da cobra

extern game_init, game_update
extern input_handle_events, render_frame
extern SDL_Init, SDL_CreateWindow, SDL_CreateRenderer
extern SDL_DestroyRenderer, SDL_DestroyWindow, SDL_Quit
extern SDL_GetTicks, SDL_Delay, SDL_GetError, SDL_LogError

global main

section .rodata
    window_title:       db "Snake ASM", 0
    init_error:         db "SDL_Init failed: %s", 0
    window_error:       db "SDL_CreateWindow failed: %s", 0
    renderer_error:     db "SDL_CreateRenderer failed: %s", 0

section .bss
    window:     resq 1
    renderer:   resq 1

section .text

; int main(void)
main:
    sub rsp, 8                          ; alinha a pilha em 16
    call app_init
    test eax, eax
    jz .failure

    call game_init
    call game_loop
    call app_destroy
    xor eax, eax
    jmp .exit

.failure:
    mov eax, 1

.exit:
    add rsp, 8
    ret

; Cria a janela e o renderer. Retorna eax 1 em caso de sucesso, senão 0.
app_init:
    sub rsp, 8

    mov edi, SDL_INIT_VIDEO
    call SDL_Init wrt ..plt
    lea rdi, [init_error]
    test eax, eax
    jnz .failure

    lea rdi, [window_title]
    mov esi, SDL_WINDOWPOS_CENTERED     ; x
    mov edx, SDL_WINDOWPOS_CENTERED     ; y
    mov ecx, WINDOW_WIDTH
    mov r8d, WINDOW_HEIGHT
    mov r9d, SDL_WINDOW_SHOWN
    call SDL_CreateWindow wrt ..plt
    lea rdi, [window_error]
    test rax, rax
    jz .failure
    mov [window], rax

    mov rdi, rax
    mov esi, -1                         ; primeiro driver disponível
    mov edx, SDL_RENDERER_ACCELERATED
    call SDL_CreateRenderer wrt ..plt
    lea rdi, [renderer_error]
    test rax, rax
    jz .failure
    mov [renderer], rax

    mov eax, 1
    add rsp, 8
    ret

.failure:                               ; rdi = mensagem da etapa que falhou
    add rsp, 8
    jmp report_error                    ; retorna 0 para quem chamou app_init

; rdi = formato com um %s para a mensagem da SDL. Retorna eax 0.
report_error:
    push rbx
    mov rbx, rdi
    call SDL_GetError wrt ..plt
    mov rdx, rax
    mov rsi, rbx
    mov edi, SDL_LOG_CATEGORY_APP
    xor eax, eax
    call SDL_LogError wrt ..plt
    pop rbx
    xor eax, eax
    ret

; Lê o teclado e desenha a cada quadro; a cobra anda a cada TICK_INTERVAL_MS.
game_loop:
    push rbx                            ; ebx = instante do último passo
    call SDL_GetTicks wrt ..plt
    mov ebx, eax

.frame:
    call input_handle_events
    test al, al
    jz .end

    call SDL_GetTicks wrt ..plt
    mov ecx, eax
    sub ecx, ebx
    cmp ecx, TICK_INTERVAL_MS
    jb .draw
    mov ebx, eax
    call game_update                    ; não faz nada se pausado ou encerrado

.draw:
    mov rdi, [renderer]
    call render_frame
    mov edi, 1
    call SDL_Delay wrt ..plt
    jmp .frame

.end:
    pop rbx
    ret

app_destroy:
    sub rsp, 8

    mov rdi, [renderer]
    test rdi, rdi
    jz .window
    call SDL_DestroyRenderer wrt ..plt

.window:
    mov rdi, [window]
    test rdi, rdi
    jz .quit
    call SDL_DestroyWindow wrt ..plt

.quit:
    call SDL_Quit wrt ..plt
    add rsp, 8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
