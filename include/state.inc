; Contrato de memória do jogo. Espelha game_state_data_t (constants.h)
%ifndef STATE_INC
%define STATE_INC

%define GRID_WIDTH          32
%define GRID_HEIGHT         24
%define SNAKE_MAX_LENGTH    (GRID_WIDTH * GRID_HEIGHT)
%define POSITION_SIZE       4           ; int16 x + int16 y
%define POSITION_Y          2           ; offset de y dentro da posição

%define DIR_UP              0
%define DIR_DOWN            1
%define DIR_LEFT            2
%define DIR_RIGHT           3
%define INPUT_PAUSE         5

%define STATE_RUNNING       0
%define STATE_PAUSED        1
%define STATE_GAME_OVER     2

struc game
    .body:          resb SNAKE_MAX_LENGTH * POSITION_SIZE   ; [0] é a cabeça
    .length:        resd 1
    .direction:     resd 1              ; direção aplicada no último tick
    .next_dir:      resd 1              ; direção pedida pelo jogador
    .food:          resb POSITION_SIZE
    .state:         resd 1
    .score:         resd 1
endstruc

%endif
