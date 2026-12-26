#include "constants.h"
#include "input.h"
#include "snake.h"
#include <SDL2/SDL.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

#define TILE_SIZE 20
#define WINDOW_WIDTH (GRID_WIDTH * TILE_SIZE)
#define WINDOW_HEIGHT (GRID_HEIGHT * TILE_SIZE)

typedef struct {
    SDL_Window *window;
    SDL_Renderer *renderer;
} application_context;

static bool app_init(application_context *app) {
    if (SDL_Init(SDL_INIT_VIDEO) != 0) {
        fprintf(stderr, "SDL_Init failed: %s\n", SDL_GetError());
        return false;
    }

    app->window = SDL_CreateWindow(
        "Snake ASM + C", SDL_WINDOWPOS_CENTERED, SDL_WINDOWPOS_CENTERED, WINDOW_WIDTH,
        WINDOW_HEIGHT, SDL_WINDOW_SHOWN);

    if (!app->window) {
        fprintf(stderr, "SDL_CreateWindow failed: %s\n", SDL_GetError());
        return false;
    }

    app->renderer = SDL_CreateRenderer(app->window, -1, SDL_RENDERER_ACCELERATED);

    if (!app->renderer) {
        fprintf(stderr, "SDL_CreateRenderer failed: %s\n", SDL_GetError());
        return false;
    }

    return true;
}

static void app_destroy(application_context *app) {
    if (app->renderer) {
        SDL_DestroyRenderer(app->renderer);
    }

    if (app->window) {
        SDL_DestroyWindow(app->window);
    }

    SDL_Quit();
}

static void render(application_context *app) {
    const game_state_data_t *state = game_get_state();

    SDL_SetRenderDrawColor(app->renderer, 0, 0, 0, 255);
    SDL_RenderClear(app->renderer);
    SDL_Rect food_rect = {
        state->food_position.x * TILE_SIZE, state->food_position.y * TILE_SIZE, TILE_SIZE,
        TILE_SIZE};
    SDL_SetRenderDrawColor(app->renderer, 255, 0, 0, 255);
    SDL_RenderFillRect(app->renderer, &food_rect);
    SDL_SetRenderDrawColor(app->renderer, 0, 255, 0, 255);

    for (uint32_t i = 0; i < state->snake_length; i++) {
        SDL_Rect rect = {
            state->snake_body[i].x * TILE_SIZE, state->snake_body[i].y * TILE_SIZE, TILE_SIZE,
            TILE_SIZE};
        SDL_RenderFillRect(app->renderer, &rect);
    }

    SDL_RenderPresent(app->renderer);
}

static void game_loop(application_context *app) {
    uint32_t last_tick = SDL_GetTicks();

    while (input_handle_events()) {
        uint32_t current = SDL_GetTicks();

        if (current - last_tick >= GAME_TICK_INTERVAL_MS) {
            if (!game_is_over()) {
                game_update();
            }

            last_tick = current;
        }

        render(app);
        SDL_Delay(1);
    }
}

int main(void) {
    application_context app = {0};

    if (!app_init(&app)) {
        return EXIT_FAILURE;
    }

    game_init();
    game_loop(&app);
    app_destroy(&app);

    return EXIT_SUCCESS;
}
