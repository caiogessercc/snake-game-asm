#ifndef SNAKE_CONSTANTS_H
#define SNAKE_CONSTANTS_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#define GRID_WIDTH 32
#define GRID_HEIGHT 24

#define SNAKE_MAX_LENGTH (GRID_WIDTH * GRID_HEIGHT)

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

#define GAME_TICK_INTERVAL_MS 100
#define INPUT_NONE 0
#define INPUT_UP 1
#define INPUT_DOWN 2
#define INPUT_LEFT 3
#define INPUT_RIGHT 4
#define INPUT_PAUSE 5
#define INVALID_POSITION -1
#define IS_POSITION_VALID(x, y) ((x) >= 0 && (x) < GRID_WIDTH && (y) >= 0 && (y) < GRID_HEIGHT)

#endif
