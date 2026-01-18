CC = gcc
CFLAGS = -Wall -Wextra -Iinclude -g

SRC = $(wildcard src/*.c)
OBJ = $(SRC:.c=.o)
OUT = build/app

all: $(OUT)

$(OUT): $(OBJ)
	$(CC) $(CFLAGS) $^ -o $@
clean:
	rm -f src/*.o $(OUT)
