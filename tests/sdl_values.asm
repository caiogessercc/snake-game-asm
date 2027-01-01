%include "sdl.inc"

global sdl_values

section .rodata
    align 4
    sdl_values:
        dd SDL_INIT_VIDEO, SDL_WINDOWPOS_CENTERED, SDL_WINDOW_SHOWN, SDL_RENDERER_ACCELERATED
        dd SDL_LOG_CATEGORY_APP, SDL_QUIT, SDL_KEYDOWN, SDL_EVENT_SIZE, SDL_EVENT_KEY_SYM
        dd SDLK_ESCAPE, SDLK_p, SDLK_RIGHT, SDLK_LEFT, SDLK_DOWN, SDLK_UP

section .note.GNU-stack noalloc noexec nowrite progbits
