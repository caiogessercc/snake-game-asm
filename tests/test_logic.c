#include "snake.h"
#include <assert.h>
#include <stdio.h>

static game_state_data_t *state(void) {
    return (game_state_data_t *)game_get_state();
}

static void test_growth(void) {
    game_init();
    state()->food_position = (position_t){17, 12};
    game_update();
    assert(state()->snake_length == 2);
    assert(state()->snake_body[1].x != 0);
    assert(game_get_score() == 1);
    assert(state()->snake_body[1].x == 16);
    assert(!game_is_over());
}

static void test_wall(void) {
    game_init();
    state()->food_position = (position_t){0, 0};
    for (int i = 0; i < 40; i++) {
        game_update();
    }
    assert(game_is_over());
}

static void test_pause(void) {
    game_init();
    game_set_input((direction_t)INPUT_PAUSE);
    game_update();
    assert(state()->snake_body[0].x == 16);
}

int main(void) {
    test_growth();
    test_wall();
    test_pause();
    puts("OK");
    return 0;
}
