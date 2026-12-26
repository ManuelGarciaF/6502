SOURCES := $(wildcard *.s)
ROMS := $(SOURCES:.s=.bin)
OBJECTS := $(SOURCES:.s=.o)
MAPS := $(SOURCES:.s=.map)
DEPS := $(SOURCES:.s=.d)

.PHONY: all clean
.DELETE_ON_ERROR:

all: $(ROMS)

$(ROMS): %.bin: %.o rom.cfg
	ld65 -C rom.cfg -m $(@:.bin=.map) -o $@ $<

$(OBJECTS): %.o: %.s
	ca65 --cpu 65c02 --create-dep $(@:.o=.d) -o $@ $<

clean:
	rm -f -- $(ROMS) $(OBJECTS) $(MAPS) $(DEPS)

-include $(DEPS)
