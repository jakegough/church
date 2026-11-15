# Marp deck. Source: slides/slides.md (front matter `marp: true`).
# marp-cli is shared at the repo root. PDF/PPTX export needs Chrome, Edge or Firefox installed.
# Note: Marp's PPTX is image-per-slide (not editable); use Slidev or Quarto if you need editable PowerPoint.
ENGINE  := marp
FORMATS ?= pdf pptx
include $(dir $(lastword $(MAKEFILE_LIST)))common.mk

.PHONY: help-targets
help-targets:
	@echo "  make serve   live preview server with hot reload (http://localhost:8080)"
	@echo "  make pdf     $(DIST)/$(NAME).pdf"
	@echo "  make pptx    $(DIST)/$(NAME).pptx (slides are images, not editable)"
	@echo "  make html    $(DIST)/$(NAME).html (single file, open in any browser)"

MARP := "$(ROOT)/node_modules/.bin/marp"

$(ROOT)/node_modules/.bin/marp:
	@$(MAKE) --no-print-directory -C "$(ROOT)" install-node

.PHONY: pdf pptx html
serve: $(ROOT)/node_modules/.bin/marp
	$(MARP) --server --allow-local-files $(SLIDES)

pdf: $(ROOT)/node_modules/.bin/marp | $(DIST)
	$(MARP) $(SLIDES)/slides.md --pdf --allow-local-files -o $(DIST)/$(NAME).pdf

pptx: $(ROOT)/node_modules/.bin/marp | $(DIST)
	$(MARP) $(SLIDES)/slides.md --pptx --allow-local-files -o $(DIST)/$(NAME).pptx

html: $(ROOT)/node_modules/.bin/marp | $(DIST)
	$(MARP) $(SLIDES)/slides.md --html --allow-local-files -o $(DIST)/$(NAME).html
