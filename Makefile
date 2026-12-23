CC = gcc
CFLAGS = -Wall -Wextra -std=c11

all: app

app: src/main.c src/telemetry.c
	$(CC) $(CFLAGS) src/main.c src/telemetry.c -o app

test: tests/test_telemetry.c src/telemetry.c
	$(CC) $(CFLAGS) tests/test_telemetry.c src/telemetry.c -o test_runner
	./test_runner

clean:
	rm -f app test_runner
