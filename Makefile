CCC=gcc
TARGET=-arch arm64 -mmacosx-version-min=26.0
CCFLAGS=-Wall -Werror -g -I. $(TARGET)
SOURCES=    $(wildcard src/*.m) 
OBJECTS=    $(addprefix build/,$(SOURCES:.m=.o))
PRIVATE_FRAMEWORKS:= $(shell xcrun --show-sdk-path)/System/Library/PrivateFrameworks
FRAMEWORKS:= -F$(PRIVATE_FRAMEWORKS) -framework login -framework AppKit -framework IOKit -framework Foundation -framework ScriptingBridge
LIBRARIES:= -lobjc
LDFLAGS=$(TARGET) $(LIBRARIES) $(FRAMEWORKS)
EXECUTABLE= build/usb-lock
PREFIX=/usr/local

all: $(SOURCES) $(EXECUTABLE)

clean:
	rm -f $(OBJECTS) $(EXECUTABLE)

install: $(EXECUTABLE)
	install -m 0755 $(EXECUTABLE) $(PREFIX)/bin

$(EXECUTABLE): $(OBJECTS)
	$(CCC) -o $@ $(OBJECTS) $(CFLAGS) $(LDFLAGS) -o $(EXECUTABLE)

$(OBJECTS) : $(SOURCES)
	mkdir -p $(dir $@)
	$(CCC) $(CCFLAGS) -c -o $@ $^

.PHONY: install
