CC = gcc
CFLAGS = -Wall -Wextra -std=c11 -O2
TARGET = allocator
SRC = src/memory_allocator.c

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) $(SRC) -o $(TARGET)

test: $(TARGET)
	./$(TARGET) 1048576 tests/sample_workload.txt

clean:
	rm -f $(TARGET) *.o
