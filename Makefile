ASM      := nasm
ASMFLAGS := -f elf64 -g -F dwarf -Iinclude/
CFLAGS   := -std=c17 -Wall -Wextra -g -Iinclude
LDLIBS   := -lSDL2

APP   := src/main.asm src/input.asm src/render.asm
LOGIC := src/state.asm src/snake.asm src/food.asm src/collision.asm src/game.asm

APP_OBJS   := $(APP:%=build/%.o)
LOGIC_OBJS := $(LOGIC:%=build/%.o)
TEST_OBJ   := build/tests/test_logic.c.o
SDL_CHECK  := build/tests/test_sdl.c.o build/tests/sdl_values.asm.o

.PHONY: all run test test-sdl clean
all: build/snake

build/snake: $(APP_OBJS) $(LOGIC_OBJS)
	$(CC) $^ -o $@ $(LDLIBS)

build/test_logic: $(TEST_OBJ) $(LOGIC_OBJS)
	$(CC) $^ -o $@

build/%.c.o: %.c
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -c $< -o $@

build/%.asm.o: %.asm
	@mkdir -p $(@D)
	$(ASM) $(ASMFLAGS) $< -o $@

run: all
	./build/snake

test: build/test_logic
	./build/test_logic

build/test_sdl: $(SDL_CHECK)
	$(CC) $^ -o $@

test-sdl: build/test_sdl
	./build/test_sdl

clean:
	$(RM) -r build

$(filter %.asm.o,$(APP_OBJS) $(LOGIC_OBJS) $(SDL_CHECK)): $(wildcard include/*.inc)
$(filter %.c.o,$(APP_OBJS)) $(TEST_OBJ): $(wildcard include/*.h)
