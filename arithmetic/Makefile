CC = gcc
CFLAGS = -m32 -Wall -Wextra -g
ASFLAGS = -m32 -g

TARGET = arithmetic

all: $(TARGET)

$(TARGET): main.o arithmetic.o
	$(CC) $(CFLAGS) -o $(TARGET) main.o arithmetic.o

main.o: main.c arithmetic.h
	$(CC) $(CFLAGS) -c main.c -o main.o

arithmetic.o: arithmetic.s
	$(CC) $(ASFLAGS) -c arithmetic.s -o arithmetic.o

clean:
	rm -f *.o $(TARGET)

.PHONY: all clean