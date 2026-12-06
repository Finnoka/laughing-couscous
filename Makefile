CC = gcc

BUILD_ROOT = build
SRC_DIR = src
RAYLIB_DIR = third_party/raylib/src

CFLAGS = -std=c11 -Wall -Wextra -Wpedantic -MMD -MP -I$(RAYLIB_DIR)

LDFLAGS = -L$(RAYLIB_DIR)

LDLIBS = -lraylib -lopengl32 -lgdi32 -lwinmm

BUILD ?= release

ifeq ($(BUILD), release)
 CFLAGS += -Os -DNDEBUG
 LDFLAGS += -s
 BUILD_DIR = $(BUILD_ROOT)/release
else ifeq ($(BUILD), debug)
 CFLAGS += -O0 -g
 BUILD_DIR = $(BUILD_ROOT)/debug
else
 $(error BUILD version must be either 'release' or 'debug' but was: '$(BUILD)')
endif

TARGET = app.exe

.PHONY: all clean

all: $(BUILD_DIR)/$(TARGET)

$(BUILD_DIR):
	mkdir -p $@

SRC = $(wildcard $(SRC_DIR)/*.c)
OBJ = $(patsubst $(SRC_DIR)/%.c,$(BUILD_DIR)/%.o,$(SRC))
DEP = $(patsubst $(BUILD_DIR)/%.o,$(BUILD_DIR)/%.d,$(OBJ))

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD_DIR)/$(TARGET): $(OBJ) | $(BUILD_DIR)
	$(CC) $(LDFLAGS) $^ -o $@ $(LDLIBS)

clean:
	rm -rf $(BUILD_ROOT)

-include $(DEP)