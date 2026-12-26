#ifndef RENDER_H
#define RENDER_H

#include <SDL2/SDL.h>

#define TILE_SIZE 20

/**
 * Desenha o quadro atual (fundo, comida e cobra) e o apresenta na janela.
 */
void render_frame(SDL_Renderer *renderer);

#endif
