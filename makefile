CC=gcc
LIBS=libs
INC=$(LIBS)/inc
CFLAGS=-Wall -I$(INC)

all: test_ll test_cll test_cdll test_da

test_da: test_da
test_ll: test_ll
test_cll: test_cll
test_cdll: test_cdll

tests/%.o: tests/%.c
	$(CC) $(CFLAGS) -c -o $@ $<

$(LIBS)/%.o: $(LIBS)/%.c $(INC)/%.h
	$(CC) $(CFLAGS) -c -o $@ $<

test_%: tests/test_%.o $(LIBS)/%.o
	$(CC) $(CFLAGS) -o $@ $^

.PHONY: clean
clean:
	rm -f $(wildcard tests/*.o) $(wildcard libs/*.o)
