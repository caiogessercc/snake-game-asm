%include "view.inc"
default rel

extern game_get_state
extern SDL_SetRenderDrawColor, SDL_RenderClear, SDL_RenderFillRect, SDL_RenderPresent

global render_frame

section .text

; void render_frame(SDL_Renderer *renderer /* rdi */)
; Desenha fundo, comida e cobra, e apresenta o quadro.
render_frame:
    push rbx                            ; rbx = renderer
    push r12                            ; r12 = estado do jogo
    push r13                            ; r13 = índice do segmento
    mov rbx, rdi

    call game_get_state
    mov r12, rax

    mov rdi, rbx                        ; fundo preto
    xor esi, esi
    xor edx, edx
    call set_color
    mov rdi, rbx
    call SDL_RenderClear wrt ..plt

    mov rdi, rbx                        ; comida vermelha
    mov esi, 255
    xor edx, edx
    call set_color
    mov rdi, rbx
    mov esi, [r12 + game.food]
    call draw_cell

    mov rdi, rbx                        ; cobra verde
    xor esi, esi
    mov edx, 255
    call set_color
    xor r13d, r13d

.next_segment:
    cmp r13d, [r12 + game.length]
    jae .present
    mov rdi, rbx
    mov esi, [r12 + r13 * POSITION_SIZE + game.body]
    call draw_cell
    inc r13d
    jmp .next_segment

.present:
    mov rdi, rbx
    call SDL_RenderPresent wrt ..plt

    pop r13
    pop r12
    pop rbx
    ret

; Define a cor atual, sempre opaca e sem componente azul.
; rdi = renderer, esi = vermelho, edx = verde
set_color:
    xor ecx, ecx                        ; azul
    mov r8d, 255                        ; alfa
    jmp SDL_SetRenderDrawColor wrt ..plt    ; a SDL retorna direto a quem chamou

; Pinta uma célula do tabuleiro com a cor atual.
; rdi = renderer, esi = position_t (x nos 16 bits baixos, y nos altos)
draw_cell:
    sub rsp, 24                         ; SDL_Rect (16 bytes) + 8 de alinhamento
    movsx eax, si
    imul eax, eax, TILE_SIZE
    mov [rsp], eax                      ; rect.x
    sar esi, 16
    imul esi, esi, TILE_SIZE
    mov [rsp + 4], esi                  ; rect.y
    mov dword [rsp + 8], TILE_SIZE      ; rect.w
    mov dword [rsp + 12], TILE_SIZE     ; rect.h
    mov rsi, rsp
    call SDL_RenderFillRect wrt ..plt
    add rsp, 24
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
