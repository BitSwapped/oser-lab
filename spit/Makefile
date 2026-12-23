NAME    = spit

CC      = cc
CFLAGS  = -Wall -Wextra -Werror -std=c17 -g

SRC_DIR = src
OBJ_DIR = obj
BIN_DIR = bin

EXEC    = $(BIN_DIR)/$(NAME)


SRCS    = $(wildcard $(SRC_DIR)/*.c $(SRC_DIR)/*/*.c)
OBJS    = $(patsubst $(SRC_DIR)/%.c,$(OBJ_DIR)/%.o,$(SRCS))
DEPS    = $(patsubst $(SRC_DIR)/%.c,$(OBJ_DIR)/%.d,$(SRCS))


all: $(EXEC)

$(EXEC): $(OBJS) | $(BIN_DIR)
	$(CC) $(LDFLAGS) $^ $(LDLIBS) -o $@

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -MMD -MP -c $< -o $@

$(BIN_DIR):
	@mkdir -p $@


run: all
	@./$(EXEC)

test:
	@./tests/run.sh

watch:
	find $(SRC_DIR) -type f | entr -c make run


clean:
	$(RM) -r $(OBJ_DIR) $(BIN_DIR)

-include $(DEPS)


.PHONY: all run test watch clean
