SHELL := /bin/zsh
export PATH := $(PATH):/opt/homebrew/bin:/usr/local/bin

SRC ?= resume.typ
OUT ?= $(basename $(notdir $(SRC))).pdf

.PHONY: all build watch open clean check help typst typst-watch typst-open

all: build

help:
	@echo "Usage (Typst):"
	@echo "  make [build]        Build Typst ($(SRC) -> $(OUT))"
	@echo "  make watch          Auto-rebuild Typst on changes"
	@echo "  make open           Build (if needed) and open $(OUT)"
	@echo "  make clean          Remove generated PDF ($(OUT))"
	@echo "  make check          Check installed Typst CLI & VS Code extension"
	@echo ""
	@echo "Options:"
	@echo "  SRC=other.typ       Build a different .typ file"
	@echo "  OUT=custom.pdf      Override output PDF filename"

build:
	@if ! command -v typst >/dev/null 2>&1; then \
		echo "Error: 'typst' CLI not found."; \
		echo "Install on macOS with:"; \
		echo "  brew install typst"; \
		exit 1; \
	fi
	@typst compile "$(SRC)" "$(OUT)"
	@echo "Built ./$(OUT)"

watch:
	@if ! command -v typst >/dev/null 2>&1; then \
		echo "Error: 'typst' CLI not found. Install with: brew install typst"; \
		exit 1; \
	fi
	@typst watch "$(SRC)" "$(OUT)"

open:
	@if [ ! -f "$(OUT)" ]; then $(MAKE) build SRC="$(SRC)" OUT="$(OUT)"; fi
	@open "$(OUT)"

clean:
	@rm -f "$(OUT)"
	@echo "Removed ./$(OUT)"

typst: build
typst-watch: watch
typst-open: open

check:
	@echo "=== Typst CLI ==="
	@if command -v typst >/dev/null 2>&1; then \
		printf "  [OK]      %-10s (%s)\n" "typst" "$$(command -v typst)"; \
	else \
		echo "  [MISSING] typst (install: brew install typst)"; \
	fi
	@echo ""
	@echo "=== VS Code Extensions ==="
	@if command -v code >/dev/null 2>&1; then \
		if code --list-extensions 2>/dev/null | grep -qi "^myriad-dreamin\.tinymist$$"; then \
			echo "  [OK]      myriad-dreamin.tinymist"; \
		else \
			echo "  [MISSING] myriad-dreamin.tinymist (install: code --install-extension myriad-dreamin.tinymist)"; \
		fi; \
	else \
		echo "  [INFO]    'code' CLI not found"; \
	fi
