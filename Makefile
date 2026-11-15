# Repo-level (cross-presentation) tasks. Per-presentation builds live in each deck's own Makefile:
#     make -C 2026/<deck> pdf|pptx|serve      (or cd into the deck and run `make pdf`)
# `make` with no target prints help; it never downloads anything.

ROOT := $(CURDIR)
include mk/quarto-bin.mk

DECKS := $(patsubst %/Makefile,%,$(wildcard [0-9][0-9][0-9][0-9]/*/Makefile))

MAKEFLAGS += --no-print-directory
.DEFAULT_GOAL := help
.PHONY: help install install-node install-browser install-quarto check list build clean-decks clean-tools new

help:
	@echo "Repo targets:"
	@echo "  make install          shared toolchain: npm deps (Slidev, Marp, pptxgenjs) + Chromium for PDF export"
	@echo "  make install-quarto   optional: Quarto into .tools/quarto (only for Quarto decks); QUARTO_VERSION=x.y.z pins"
	@echo "  make check            verify the toolchain (node, npm deps, quarto)"
	@echo "  make list             list decks and their engines"
	@echo "  make build            build every deck's distributables (dist/ in each deck)"
	@echo "  make new ENGINE=slidev|marp|quarto NAME=YYYY-MM-DD-slug   scaffold a deck from templates/"
	@echo "  make clean-decks      remove every deck's dist/"
	@echo "  make clean-tools      remove .tools/ (local Quarto)"
	@echo "Per deck: cd <YYYY>/<deck> && make help"

# --- toolchain ---------------------------------------------------------------------------------
install: install-node install-browser

install-node:
	npm install

# Chromium is what Slidev uses for PDF export; it is cached per-user, so this is quick once done.
install-browser: install-node
	npx playwright install chromium

install-quarto: $(LOCAL_QUARTO)

check:
	@echo "node:     $$(node -v 2>/dev/null || echo MISSING) (need >= 22.12)"
	@echo "slidev:   $$(test -x node_modules/.bin/slidev && echo ok || echo 'missing: make install')"
	@echo "marp:     $$(test -x node_modules/.bin/marp && echo ok || echo 'missing: make install')"
	@echo "quarto:   $$("$(QUARTO_BIN)" --version 2>/dev/null || echo 'not installed (only needed for quarto decks): make install-quarto')"

# --- decks -------------------------------------------------------------------------------------
list:
	@for d in $(DECKS); do echo "$$d  [$$(grep -h -o -E '(slidev|marp|quarto)\.mk' $$d/Makefile | sed 's/\.mk//')]"; done

build:
	@for d in $(DECKS); do echo "== $$d"; $(MAKE) --no-print-directory -C $$d all || exit 1; done

clean-decks:
	@for d in $(DECKS); do $(MAKE) --no-print-directory -C $$d clean; done

new:
	@bash tools/new-deck.sh "$(ENGINE)" "$(NAME)"

clean-tools:
	rm -rf $(TOOLS_DIR)
