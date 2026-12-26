ASM      := nasm
ASMFLAGS := -f elf64 -g -F dwarf -Iinclude/
CFLAGS   := -std=c17 -Wall -Wextra -g -Iinclude
LDLIBS   := -lSDL2

APP   := src/main.c src/input.c src/render.c
LOGIC := src/state.asm src/snake.asm src/food.asm src/collision.asm src/game.asm

.PHONY: all run test clean
all: build/snake

build/snake: $(APP:%=build/%.o) $(LOGIC:%=build/%.o)
	$(CC) $^ -o $@ $(LDLIBS)

build/test_logic: build/tests/test_logic.c.o $(LOGIC:%=build/%.o)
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

clean:
	$(RM) -r build

$(LOGIC:%=build/%.o): $(wildcard include/*.inc)
$(APP:%=build/%.o) build/tests/test_logic.c.o: $(wildcard include/*.h)
