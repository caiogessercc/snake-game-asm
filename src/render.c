#include "render.h"
#include "snake.h"

void render_frame(SDL_Renderer *renderer) {
    const game_state_data_t *state = game_get_state();

    SDL_SetRenderDrawColor(renderer, 0, 0, 0, 255);
    SDL_RenderClear(renderer);
    SDL_Rect food_rect = {
        state->food_position.x * TILE_SIZE, state->food_position.y * TILE_SIZE, TILE_SIZE,
        TILE_SIZE};
    SDL_SetRenderDrawColor(renderer, 255, 0, 0, 255);
    SDL_RenderFillRect(renderer, &food_rect);
    SDL_SetRenderDrawColor(renderer, 0, 255, 0, 255);

    for (uint32_t i = 0; i < state->snake_length; i++) {
        SDL_Rect rect = {
            state->snake_body[i].x * TILE_SIZE, state->snake_body[i].y * TILE_SIZE, TILE_SIZE,
            TILE_SIZE};
        SDL_RenderFillRect(renderer, &rect);
    }

    SDL_RenderPresent(renderer);
}
