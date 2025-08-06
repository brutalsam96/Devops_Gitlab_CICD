CC = gcc
SRC = main.c
OUT = build/DO

all: main test

main:
	mkdir -p build
	$(CC) $(SRC) -o $(OUT)

test: main
	@echo "Running tests..."
	@./$(OUT) 1 | grep -q "Learning to Linux" && echo "Test 1 passed" || echo "Test 1 failed"
	@./$(OUT) 2 | grep -q "Learning to work with Network" && echo "Test 2 passed" || echo "Test 2 failed"
	@./$(OUT) 3 | grep -q "Learning to Monitoring" && echo "Test 3 passed" || echo "Test 3 failed"
	@./$(OUT) 4 | grep -q "Learning to extra Monitoring" && echo "Test 4 passed" || echo "Test 4 failed"
	@./$(OUT) 5 | grep -q "Learning to Docker" && echo "Test 5 passed" || echo "Test 5 failed"
	@./$(OUT) 6 | grep -q "Learning to CI/CD" && echo "Test 6 passed" || echo "Test 6 failed"
	@./$(OUT) 7 | grep -q "Bad number!" && echo "Test invalid input passed" || echo "Test invalid input failed"
	@./$(OUT)    | grep -q "Bad number of arguments!" && echo "Test no args passed" || echo "Test no args failed"

clean:
	rm -rf build/
