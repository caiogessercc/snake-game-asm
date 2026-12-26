#include "input.h"
#include "snake.h"
#include <SDL2/SDL.h>

/**
 * @return false se a tecla pede para sair.
 */
static bool handle_key(SDL_Keycode key) {
    switch (key) {
        case SDLK_ESCAPE:
            return false;

        case SDLK_UP:
            game_set_input(DIRECTION_UP);
            break;

        case SDLK_DOWN:
            game_set_input(DIRECTION_DOWN);
            break;

        case SDLK_LEFT:
            game_set_input(DIRECTION_LEFT);
            break;

        case SDLK_RIGHT:
            game_set_input(DIRECTION_RIGHT);
            break;

        case SDLK_p:
            game_set_input(INPUT_PAUSE);
            break;

        default:
            break;
    }

    return true;
}

bool input_handle_events(void) {
    SDL_Event event;
    bool keep_running = true;

    while (SDL_PollEvent(&event)) {
        if (event.type == SDL_QUIT) {
            keep_running = false;
        } else if (event.type == SDL_KEYDOWN && !handle_key(event.key.keysym.sym)) {
            keep_running = false;
        }
    }

    return keep_running;
}
