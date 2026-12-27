; Medidas da interface, compartilhadas pela janela e pelo desenho.
%ifndef VIEW_INC
%define VIEW_INC

%include "state.inc"

%define TILE_SIZE       20          ; lado de uma célula em pixels
%define WINDOW_WIDTH    (GRID_WIDTH * TILE_SIZE)
%define WINDOW_HEIGHT   (GRID_HEIGHT * TILE_SIZE)

%endif
