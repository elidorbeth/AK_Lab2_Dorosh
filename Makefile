CXX      := g++
CXXFLAGS := -std=c++17 -Wall -Wextra -O2 -Iinclude

BUILD_DIR := build
OBJ_DIR   := $(BUILD_DIR)/obj
LIB_DIR   := $(BUILD_DIR)/lib
BIN_DIR   := $(BUILD_DIR)/bin

LIB_NAME := libcalc.a
APP_NAME := calc_app

LIB_OBJS := $(OBJ_DIR)/calculator.o
APP_OBJS := $(OBJ_DIR)/main.o

.PHONY: all clean

all: $(BIN_DIR)/$(APP_NAME)

$(BIN_DIR)/$(APP_NAME): $(LIB_DIR)/$(LIB_NAME) $(APP_OBJS) | $(BIN_DIR)
	$(CXX) $(CXXFLAGS) -o $@ $(APP_OBJS) -L$(LIB_DIR) -lcalc

$(LIB_DIR)/$(LIB_NAME): $(LIB_OBJS) | $(LIB_DIR)
	ar rcs $@ $(LIB_OBJS)

$(OBJ_DIR)/calculator.o: src/calculator.cpp include/calculator.h | $(OBJ_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(OBJ_DIR)/main.o: src/main.cpp include/calculator.h | $(OBJ_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(OBJ_DIR) $(LIB_DIR) $(BIN_DIR):
	mkdir -p $@

clean:
	rm -rf $(BUILD_DIR)
