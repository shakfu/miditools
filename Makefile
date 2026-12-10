INSTALL_DIR = /usr/local/bin
SENDMIDI_CMAKE = SendMIDI/CMakeLists.txt
RECEIVEMIDI_CMAKE = ReceiveMIDI/CMakeLists.txt
# SendMIDI and ReceiveMIDI ship identical JUCE patches; see SendMIDI/Patches/README.md.
JUCE_PATCHES = $(wildcard SendMIDI/Patches/*.patch)
# Patches target JuceLibraryCode/modules; JUCE ships CRLF, the patches are LF.
JUCE_APPLY = git -C JUCE apply -p3 --directory=modules --ignore-whitespace --whitespace=nowarn


.PHONY: setup patch-juce configure build install clean

all: build

$(RECEIVEMIDI_CMAKE): cmake/receivemidi.cmake
	@cp cmake/receivemidi.cmake $(RECEIVEMIDI_CMAKE)

$(SENDMIDI_CMAKE): cmake/sendmidi.cmake
	@cp cmake/sendmidi.cmake $(SENDMIDI_CMAKE)

patch-juce:
	@for p in $(JUCE_PATCHES); do \
		$(JUCE_APPLY) --reverse --check ../$$p 2>/dev/null || \
		$(JUCE_APPLY) ../$$p || exit 1; \
	done

setup: $(RECEIVEMIDI_CMAKE) $(SENDMIDI_CMAKE) patch-juce

configure: setup
	@mkdir -p build && cd build && cmake ..

build: configure
	@cd build && $(MAKE)

install:
	cp build/ReceiveMIDI/receivemidi_artefacts/receivemidi $(INSTALL_DIR)
	cp build/SendMIDI/sendmidi_artefacts/sendmidi $(INSTALL_DIR)

clean:
	@rm -rf build $(RECEIVEMIDI_CMAKE) $(SENDMIDI_CMAKE)
