VERSION := $(strip $(shell cat VERSION.txt))
$(if $(VERSION),,$(error VERSION.txt is missing or empty))

ifeq ($(OS),Windows_NT)
	VENV_PY_REL := .venv/Scripts/python.exe
else
	VENV_PY_REL := .venv/bin/python
endif

.PHONY: all setup build test verify version clean

all: build

version:
	@echo $(VERSION)

setup:
	@echo "Setting up vault Python subprojects (version $(VERSION))..."
	@if [ -d "08-Squad-Agent" ]; then $(MAKE) -C 08-Squad-Agent setup; fi
	@if [ -d "09-RAG-Engine" ]; then $(MAKE) -C 09-RAG-Engine setup; fi

build:
	@echo "Verifying vault & Python subprojects (version $(VERSION))..."
	@test -f "VERSION.txt"
	@if [ -d "08-Squad-Agent" ]; then $(MAKE) -C 08-Squad-Agent check-venv && "08-Squad-Agent/$(VENV_PY_REL)" -m py_compile 08-Squad-Agent/main.py; fi
	@if [ -d "09-RAG-Engine" ]; then $(MAKE) -C 09-RAG-Engine check-venv && "09-RAG-Engine/$(VENV_PY_REL)" -m py_compile 09-RAG-Engine/main.py; fi

test:
	@echo "Running vault subproject tests (version $(VERSION))..."
	@if [ -d "08-Squad-Agent" ]; then $(MAKE) -C 08-Squad-Agent test; fi
	@if [ -d "09-RAG-Engine" ]; then $(MAKE) -C 09-RAG-Engine test; fi

verify:
	@echo "Running vault subproject verification (version $(VERSION))..."
	@if [ -d "08-Squad-Agent" ]; then $(MAKE) -C 08-Squad-Agent verify; fi
	@if [ -d "09-RAG-Engine" ]; then $(MAKE) -C 09-RAG-Engine verify; fi

clean:
	@echo "Cleaning build artifacts..."
	@rm -rf dist build *.egg-info target/
	@if [ -d "08-Squad-Agent" ]; then $(MAKE) -C 08-Squad-Agent clean; fi
	@if [ -d "09-RAG-Engine" ]; then $(MAKE) -C 09-RAG-Engine clean; fi
