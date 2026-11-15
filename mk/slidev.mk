# Slidev deck. Source: slides/slides.md (+ layouts/, components/, style.css, public/).
# Toolchain is shared at the repo root (node_modules); `make install` there once.
ENGINE  := slidev
FORMATS ?= pdf pptx
include $(dir $(lastword $(MAKEFILE_LIST)))common.mk

.PHONY: help-targets
help-targets:
	@echo "  make serve   live dev server with hot reload (http://localhost:3030)"
	@echo "  make pdf     $(DIST)/$(NAME).pdf, one page per slide (final state, no click steps)"
	@echo "  make pptx    $(DIST)/$(NAME).pptx, native editable text boxes (see tools/slidev-to-pptx.mjs for limits)"
	@echo "  make spa     static website in $(DIST)/spa/ (host anywhere)"

SLIDEV := "$(ROOT)/node_modules/.bin/slidev"

# Bootstrap: any build target installs the shared toolchain if it is missing.
$(ROOT)/node_modules/.bin/slidev:
	@$(MAKE) --no-print-directory -C "$(ROOT)" install-node

.PHONY: pdf pptx spa
serve: $(ROOT)/node_modules/.bin/slidev
	cd $(SLIDES) && $(SLIDEV) slides.md --open

pdf: $(ROOT)/node_modules/.bin/slidev | $(DIST)
	cd $(SLIDES) && $(SLIDEV) export slides.md --output ../$(DIST)/$(NAME).pdf

pptx: $(ROOT)/node_modules/.bin/slidev | $(DIST)
	node "$(ROOT)/tools/slidev-to-pptx.mjs" $(SLIDES)/slides.md $(DIST)/$(NAME).pptx

spa: $(ROOT)/node_modules/.bin/slidev
	cd $(SLIDES) && $(SLIDEV) build slides.md --out ../$(DIST)/spa --base ./
