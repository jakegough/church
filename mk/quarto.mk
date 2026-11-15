# Quarto deck. Source: slides/slides.qmd (revealjs + pptx formats in its YAML).
# Quarto is installed to <repo>/.tools/quarto (make install-quarto) or taken from PATH.
# PDF is not offered: Quarto's PDF needs a LaTeX install. Use `make html` and print to PDF if needed.
ENGINE  := quarto
FORMATS ?= html pptx
include $(dir $(lastword $(MAKEFILE_LIST)))common.mk
include $(dir $(lastword $(MAKEFILE_LIST)))quarto-bin.mk

.PHONY: help-targets
help-targets:
	@echo "  make serve   live preview with hot reload"
	@echo "  make html    $(DIST)/$(NAME).html (revealjs, self-contained single file)"
	@echo "  make pptx    $(DIST)/$(NAME).pptx (native PowerPoint)"

# Quarto writes next to its source, so render inside slides/ and move the result into dist/.
.PHONY: html pptx
serve: $(QUARTO_BIN)
	cd $(SLIDES) && $(QUARTO) preview slides.qmd

html: $(QUARTO_BIN) | $(DIST)
	cd $(SLIDES) && $(QUARTO) render slides.qmd --to revealjs --output $(NAME).html && mv $(NAME).html ../$(DIST)/

pptx: $(QUARTO_BIN) | $(DIST)
	cd $(SLIDES) && $(QUARTO) render slides.qmd --to pptx --output $(NAME).pptx && mv $(NAME).pptx ../$(DIST)/
