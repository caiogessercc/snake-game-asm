#include <SDL2/SDL.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

extern const uint32_t sdl_values[];

typedef struct {
    const char *name;
    uint32_t header_value;
} check_t;

static int report(check_t check, uint32_t asm_value) {
    int differs = asm_value != check.header_value;

    printf(
        "%-26s 0x%08X  0x%08X  %10u  %s\n", check.name, asm_value, check.header_value,
        check.header_value, differs ? "ERRO" : "OK");

    return differs;
}

int main(void) {
    const check_t checks[] = {
        {"SDL_INIT_VIDEO", SDL_INIT_VIDEO},
        {"SDL_WINDOWPOS_CENTERED", SDL_WINDOWPOS_CENTERED},
        {"SDL_WINDOW_SHOWN", SDL_WINDOW_SHOWN},
        {"SDL_RENDERER_ACCELERATED", SDL_RENDERER_ACCELERATED},
        {"SDL_LOG_CATEGORY_APP", SDL_LOG_CATEGORY_APPLICATION},
        {"SDL_QUIT", SDL_QUIT},
        {"SDL_KEYDOWN", SDL_KEYDOWN},
        {"SDL_EVENT_SIZE", sizeof(SDL_Event)},
        {"SDL_EVENT_KEY_SYM", offsetof(SDL_Event, key.keysym.sym)},
        {"SDLK_ESCAPE", SDLK_ESCAPE},
        {"SDLK_p", SDLK_p},
        {"SDLK_RIGHT", SDLK_RIGHT},
        {"SDLK_LEFT", SDLK_LEFT},
        {"SDLK_DOWN", SDLK_DOWN},
        {"SDLK_UP", SDLK_UP}};
    const size_t total = sizeof checks / sizeof checks[0];
    int failures = 0;

    printf("%-26s %-10s  %-10s  %10s  %s\n", "CONSTANTE", "ASM", "HEADER", "DECIMAL", "STATUS");

    for (size_t i = 0; i < total; i++) {
        failures += report(checks[i], sdl_values[i]);
    }

    printf("\n%zu verificadas, %d com erro\n", total, failures);
    return failures != 0;
}
