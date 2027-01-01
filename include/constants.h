#ifndef SNAKE_CONSTANTS_H
#define SNAKE_CONSTANTS_H

#include <stdint.h>

#define GRID_WIDTH 32
#define GRID_HEIGHT 24
#define SNAKE_MAX_LENGTH (GRID_WIDTH * GRID_HEIGHT)

#define INPUT_PAUSE 5

typedef struct {
    int16_t x;
    int16_t y;
} position_t;

typedef enum {
    DIRECTION_UP = 0,
    DIRECTION_DOWN = 1,
    DIRECTION_LEFT = 2,
    DIRECTION_RIGHT = 3
} direction_t;

typedef enum {
    GAME_STATE_RUNNING = 0,
    GAME_STATE_PAUSED = 1,
    GAME_STATE_GAME_OVER = 2
} game_state_t;

typedef struct {
    position_t snake_body[SNAKE_MAX_LENGTH];
    uint32_t snake_length;
    direction_t current_direction;
    direction_t next_direction;
    position_t food_position;
    game_state_t game_state;
    uint32_t score;
} game_state_data_t;

#endif
