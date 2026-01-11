# ----- The Compilng tool chain ----- #
# sudo apt install -y build-essential cmake ocl-icd-opencl-dev opencl-headers clinfo


# ----- Compiler and Flags ----- #
# Notice that since host code is not always the bottleneck
# -O2 is a general option while - O3
CC = gcc
CFLAGS = -Wall -O2 -std=c99
LDFLAGS = -lOpenCL -lm

# ----- Source Files Setup and Variable Expansion for Object Files ----- #
SRC = main.c alg.c
OBJ = $(SRC:.c=.o)
TARGET = matrix_mul_app

# ----- Include Paths ----- #
# -I<path> means adding <path> to the list of directories to be searched for header files
# so hear add the path ./, ./deviceA, ./deviceB to the include paths
INCLUDES = -I. -I./deviceA -I./deviceB

# ----- Compiling Rules ----- #
all: $(TARGET)

$(TARGET): $(OBJ)
	$(CC) $(OBJ) -o $(TARGET) $(LDFLAGS)

%.o: %.c
	$(CC) $(CFLAGS) $(INCLUDES) -c $< -o $@

clean:
	rm -f $(OBJ) $(TARGET)

.PHONY: all clean
