; Constantes da SDL2 usadas pelo jogo. O NASM não lê os headers em C,
; então os valores são copiados deles.
%ifndef SDL_INC
%define SDL_INC

%define SDL_INIT_VIDEO              0x20
%define SDL_WINDOWPOS_CENTERED      0x2FFF0000
%define SDL_WINDOW_SHOWN            0x4
%define SDL_RENDERER_ACCELERATED    0x2
%define SDL_LOG_CATEGORY_APP        0

%define SDL_QUIT                    0x100       ; SDL_Event.type
%define SDL_KEYDOWN                 0x300
%define SDL_EVENT_SIZE              56          ; sizeof(SDL_Event)
%define SDL_EVENT_KEY_SYM           20          ; offset de key.keysym.sym

%define SDLK_ESCAPE                 27
%define SDLK_p                      'p'
%define SDLK_RIGHT                  0x4000004F
%define SDLK_LEFT                   0x40000050
%define SDLK_DOWN                   0x40000051
%define SDLK_UP                     0x40000052

%endif
