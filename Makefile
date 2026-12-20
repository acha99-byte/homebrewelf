.RECIPEPREFIX := >

ifeq ($(strip $(DEVKITPPC)),)
$(error "Set DEVKITPPC, e.g. export DEVKITPPC=/opt/devkitpro/devkitPPC")
endif

PREFIX     := $(DEVKITPPC)/bin/powerpc-eabi-
CC         := $(PREFIX)gcc
CXX        := $(PREFIX)g++
READELF    := $(PREFIX)readelf
STRIP      := $(PREFIX)strip
TARGET     := homebrew
DBG_TARGET := homebrew_dbg
DEF        := croissant.def
LEGACYWIIU := /opt/devkitpro/legacywiiu

ALL_CSRCS := $(shell find src -type f -name '*.c')
CSRCS     := $(filter-out %curl_functions.c src/dynamic_libs/% src/dynamic_libs_old/%,$(ALL_CSRCS))
CXXSRCS   := $(shell find src -type f -name '*.cpp')
OBJS      := $(CSRCS:.c=.o) $(CXXSRCS:.cpp=.o)
DBG_OBJS  := $(CSRCS:.c=.dbg.o) $(CXXSRCS:.cpp=.dbg.o)

LIB_CSRCS := $(filter-out %curl_functions.c,$(wildcard src/dynamic_libs/source/*.c))
LIB_OBJS  := $(LIB_CSRCS:.c=.o)

ARCH         := -mcpu=750 -meabi -mhard-float -fno-asynchronous-unwind-tables
CFLAGS       := -std=gnu11 $(ARCH) -O2 -Wall -fno-strict-aliasing -Isrc -I$(LEGACYWIIU) -I$(LEGACYWIIU)/include
CXXFLAGS     := -std=gnu++17 $(ARCH) -O2 -Wall -fno-strict-aliasing \
                -fno-exceptions -fno-rtti -Isrc -I$(LEGACYWIIU) -I$(LEGACYWIIU)/include
DBG_CFLAGS   := -std=gnu11 $(ARCH) -O0 -g3 -Wall -fno-strict-aliasing -Isrc -I$(LEGACYWIIU) -I$(LEGACYWIIU)/include
DBG_CXXFLAGS := -std=gnu++17 $(ARCH) -O0 -g3 -Wall -fno-strict-aliasing \
                -fno-exceptions -fno-rtti -Isrc -I$(LEGACYWIIU) -I$(LEGACYWIIU)/include

LDFLAGS     := $(ARCH) -nostartfiles -T link.ld -Wl,-z,max-page-size=4 -Wl,-Map,$(TARGET).map
DBG_LDFLAGS := $(ARCH) -nostartfiles -T link.ld -Wl,-z,max-page-size=4 -Wl,-Map,$(DBG_TARGET).map
LDLIBS      := -L$(LEGACYWIIU)/lib -llegacywiiu

.PHONY: all dynamic_libs debug clean check

all: $(TARGET).elf

dynamic_libs: $(LIB_OBJS)

debug: $(DBG_TARGET).elf

$(TARGET).elf: $(OBJS) $(DEF)
>$(CXX) $(OBJS) $(DEF) $(LDFLAGS) -o $@ $(LDLIBS)
>$(STRIP) --strip-unneeded $@

$(DBG_TARGET).elf: $(DBG_OBJS) $(DEF)
>$(CXX) $(DBG_OBJS) $(DEF) $(DBG_LDFLAGS) -o $@ $(LDLIBS)

%.o: %.c
>$(CC) $(CFLAGS) -c $< -o $@

%.o: %.cpp
>$(CXX) $(CXXFLAGS) -c $< -o $@

%.dbg.o: %.c
>$(CC) $(DBG_CFLAGS) -c $< -o $@

%.dbg.o: %.cpp
>$(CXX) $(DBG_CXXFLAGS) -c $< -o $@

check: $(TARGET).elf $(DBG_TARGET).elf
>$(READELF) -h -l $(TARGET).elf
>$(READELF) -S $(DBG_TARGET).elf | grep -E '\.debug_' || true

clean:
>rm -f $(OBJS) $(DBG_OBJS) $(LIB_OBJS) $(TARGET).elf $(TARGET).map $(DBG_TARGET).elf $(DBG_TARGET).map
