CC ?= gcc
CXX ?= g++
CFLAGS ?= -O2 -std=c11 -Wall -Wextra -Wpedantic
CXXFLAGS ?= -O2 -std=c++17
LDLIBS ?= -lm
HAM := $(wildcard hamfist/*.cpp)
OBJ := main.o cw_decoder.o cw_words.o cw_pitch.o beam_bridge.o $(HAM:.cpp=.o)
.PHONY: all test clean
all: cwdecoder
cwdecoder: $(OBJ)
	$(CXX) $(LDFLAGS) -o $@ $^ $(LDLIBS)
main.o cw_decoder.o cw_pitch.o beam_bridge.o: cw_decoder.h
main.o cw_pitch.o: cw_pitch.h
main.o cw_words.o: cw_words.h
cw_decoder.o beam_bridge.o: beam_bridge.h
beam_bridge.o $(HAM:.cpp=.o): $(wildcard hamfist/*.h)
test: cwdecoder
	SAUBERRY9_TEST_ENGINE=--classic python3 tests/test_decoder.py
	python3 tests/test_beam.py
	python3 tests/test_focus.py
clean:
	rm -f cwdecoder $(OBJ)
