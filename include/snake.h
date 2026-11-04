#ifndef SNAKE_H
#define SNAKE_H

#include "constants.h"
#include <stdbool.h>
#include <stdint.h>

void game_init(void);
void game_update(void);
void game_set_input(direction_t direction);
const game_state_data_t *game_get_state(void);
game_state_t game_get_game_state(void);
bool game_is_over(void);
uint32_t game_get_score(void);
void game_reset(void);
void game_spawn_food(void);
void game_check_collisions(void);
uint32_t game_get_snake_length(void);
const position_t *game_get_snake_body(void);

#endif
