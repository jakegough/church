# Shared by every deck Makefile (via the engine fragments). Not meant to be included directly.
#
# A deck Makefile is just:
#     include ../../mk/slidev.mk        # or marp.mk / quarto.mk
# and may set these BEFORE the include:
#     NAME    := my-deck-name           # output basename (default: the deck folder name)
#     FORMATS := pdf pptx               # what `make` / `make all` builds (default: per engine)

ROOT   := $(abspath $(dir $(lastword $(MAKEFILE_LIST)))..)
NAME   ?= $(notdir $(CURDIR))
SLIDES := slides
DIST   := dist

MAKEFLAGS += --no-print-directory
.DEFAULT_GOAL := all
.PHONY: all help install serve clean

all: $(FORMATS)

install:
	@$(MAKE) --no-print-directory -C "$(ROOT)" install

clean:
	rm -rf $(DIST)

$(DIST):
	mkdir -p $(DIST)

help: help-header help-targets
	@echo "  make install first-time toolchain setup (shared, at repo root)"
	@echo "  make clean   remove $(DIST)/"

.PHONY: help-header
help-header:
	@echo "Deck: $(NAME)   (engine: $(ENGINE))"
	@echo "  make [all]   build: $(FORMATS)"
