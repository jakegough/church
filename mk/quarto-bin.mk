# Locates Quarto: the repo-local install (<repo>/.tools/quarto) if present, else `quarto` on PATH.
# Included by mk/quarto.mk and the root Makefile. Defines QUARTO_BIN (file to depend on) and QUARTO (command).
QUARTO_VERSION ?= 1.6.42
TOOLS_DIR      := $(ROOT)/.tools
QUARTO_DIR     := $(TOOLS_DIR)/quarto

UNAME_S := $(shell uname -s 2>/dev/null)
UNAME_M := $(shell uname -m 2>/dev/null)

ifneq (,$(findstring MINGW,$(UNAME_S))$(findstring MSYS,$(UNAME_S))$(findstring CYGWIN,$(UNAME_S)))
  LOCAL_QUARTO := $(QUARTO_DIR)/bin/quarto.cmd
  QUARTO_FILE  := quarto-$(QUARTO_VERSION)-win.zip
  EXTRACT       = unzip -q -o $(TOOLS_DIR)/$(QUARTO_FILE) -d $(QUARTO_DIR)
else ifeq ($(UNAME_S),Darwin)
  LOCAL_QUARTO := $(QUARTO_DIR)/bin/quarto
  QUARTO_FILE  := quarto-$(QUARTO_VERSION)-macos.tar.gz
  EXTRACT       = tar -xzf $(TOOLS_DIR)/$(QUARTO_FILE) -C $(QUARTO_DIR)
else
  ARCH         := $(if $(filter aarch64 arm64,$(UNAME_M)),arm64,amd64)
  LOCAL_QUARTO := $(QUARTO_DIR)/bin/quarto
  QUARTO_FILE  := quarto-$(QUARTO_VERSION)-linux-$(ARCH).tar.gz
  EXTRACT       = tar -xzf $(TOOLS_DIR)/$(QUARTO_FILE) -C $(QUARTO_DIR)
endif

# Prefer the local install; otherwise a system quarto if one exists; otherwise point at the local
# path so the install rule below fires.
SYSTEM_QUARTO := $(shell command -v quarto 2>/dev/null)
ifeq ($(wildcard $(LOCAL_QUARTO)),)
  ifneq ($(SYSTEM_QUARTO),)
    QUARTO_BIN := $(SYSTEM_QUARTO)
  else
    QUARTO_BIN := $(LOCAL_QUARTO)
  endif
else
  QUARTO_BIN := $(LOCAL_QUARTO)
endif
QUARTO := "$(QUARTO_BIN)"

BASE_URL := https://github.com/quarto-dev/quarto-cli/releases/download/v$(QUARTO_VERSION)

$(LOCAL_QUARTO):
	mkdir -p $(QUARTO_DIR)
	curl -fL -o $(TOOLS_DIR)/$(QUARTO_FILE) $(BASE_URL)/$(QUARTO_FILE)
	$(EXTRACT)
	rm -f $(TOOLS_DIR)/$(QUARTO_FILE)
	@echo "Installed: $(LOCAL_QUARTO)"
