# Compiler
CC := gcc

# Compiler flags
CFLAGS := -Wall -Werror

# XDP_TOOLS_PATH=/home/killian/lab/ocaml-libxdp/lib/libxdp_c/xdp-tools/
XDP_TOOLS_PATH=./lib/xdp-tools/

# Include paths
INCLUDES := -I./headers \
            -I$(XDP_TOOLS_PATH)/headers \
            -I$(XDP_TOOLS_PATH)/lib \
            -I$(XDP_TOOLS_PATH)/lib/libbpf/src \
            -I/usr/include

# Library paths
LIBPATHS := -L$(XDP_TOOLS_PATH)/lib/libxdp \
            -L$(XDP_TOOLS_PATH)/lib/libbpf/src

# Libraries to link
LIBS := $(XDP_TOOLS_PATH)/lib/libxdp/libxdp.a \
        $(XDP_TOOLS_PATH)/lib/libbpf/src/libbpf.a \
        -lelf -lz

# Source file
SRC := xdping.c

# Output executable
TARGET := xdping

# Default target
all: $(TARGET)

# Configure and build libxdp
libxdp:
	cd lib/xdp-tools && FORCE_SUBDIR_LIBBPF=1 ./configure
	$(MAKE) -C lib/xdp-tools libxdp

# Build the executable
$(TARGET): $(SRC) libxdp
	$(CC) $(CFLAGS) $(INCLUDES) -o $@ $< $(LIBPATHS) $(LIBS)

# Clean build artifacts
clean:
	rm -f $(TARGET)
	$(MAKE) -C lib/xdp-tools clean
	rm -f $(XDP_TOOLS_PATH)/config.mk

# Phony targets
.PHONY: all clean libxdp
