#include "render.h"
#include "snake.h"

/**
 * Pinta uma célula do tabuleiro com a cor atual do renderer.
 */
static void draw_cell(SDL_Renderer *renderer, position_t position) {
    SDL_Rect rect = {position.x * TILE_SIZE, position.y * TILE_SIZE, TILE_SIZE, TILE_SIZE};
    SDL_RenderFillRect(renderer, &rect);
}

void render_frame(SDL_Renderer *renderer) {
    const game_state_data_t *state = game_get_state();

    SDL_SetRenderDrawColor(renderer, 0, 0, 0, 255);
    SDL_RenderClear(renderer);

    SDL_SetRenderDrawColor(renderer, 255, 0, 0, 255);
    draw_cell(renderer, state->food_position);

    SDL_SetRenderDrawColor(renderer, 0, 255, 0, 255);
    for (uint32_t i = 0; i < state->snake_length; i++) {
        draw_cell(renderer, state->snake_body[i]);
    }

    SDL_RenderPresent(renderer);
}
