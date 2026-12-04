include source/makefile.part

TARGET	:= led_blur.gtp

TOOL_PREFIX := m68k-atari-mintelf
CC		:= ${TOOL_PREFIX}-gcc

warn	:= -Wall -Wno-unused-variable
opt		:= -O2 -m68020-60 -mtune=68060 -funswitch-loops -fomit-frame-pointer -mfastcall
#opt		:= -O2 -mcpu=5475 -fomit-frame-pointer

PREFIX	:= $(shell $(CC) -print-sysroot)/usr

SDL_CFLAGS	:= $(shell $(PREFIX)/bin/m68020-60/mfastcall/sdl-config --cflags)
SDL_LIBS	:= $(shell $(PREFIX)/bin/m68020-60/mfastcall/sdl-config --libs)
#SDL_CFLAGS	:= $(shell $(PREFIX)/bin/m5475/sdl-config --cflags)
#SDL_LIBS	:= $(shell $(PREFIX)/bin/m5475/sdl-config --libs)

CFLAGS	:= -std=gnu99 -pedantic $(warn) $(opt) -Isource $(SDL_CFLAGS)
LDFLAGS	:= -s -m68020-60 -mfastcall
#LDFLAGS	:= -s -mcpu=5475
LDLIBS	:= $(SDL_LIBS) -lxmp-lite -lm

$(TARGET): $(obj)
	$(CC) -o $@ $(LDFLAGS) $^ $(LDLIBS)

.PHONY: clean
clean:
	rm -f $(obj) $(TARGET) *~
