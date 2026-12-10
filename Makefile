INSTALL_DIR = $(HOME)/.local/bin


.PHONY: configure build install clean

all: build

configure:
	@mkdir -p build && cd build && cmake ..

build: configure
	@cd build && $(MAKE)

install:
	mkdir -p $(INSTALL_DIR)
	cp build/ReceiveMIDI/receivemidi_artefacts/receivemidi $(INSTALL_DIR)
	cp build/SendMIDI/sendmidi_artefacts/sendmidi $(INSTALL_DIR)

clean:
	@rm -rf build
