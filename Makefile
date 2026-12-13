VERSION := $(strip $(shell cat VERSION.txt))
$(if $(VERSION),,$(error VERSION.txt is missing or empty))

.PHONY: all build test version clean

all: build

version:
	@echo $(VERSION)

build:
	@echo "Verifying vault & Python subprojects (version $(VERSION))..."
	@test -f "VERSION.txt"
	@if [ -d "08-Squad-Agent" ]; then python3 -m py_compile 08-Squad-Agent/main.py; fi
	@if [ -d "09-RAG-Engine" ]; then python3 -m py_compile 09-RAG-Engine/main.py; fi

test:
	@echo "Running vault subproject tests (version $(VERSION))..."
	@if [ -d "08-Squad-Agent" ]; then $(MAKE) -C 08-Squad-Agent test; fi
	@if [ -d "09-RAG-Engine" ]; then $(MAKE) -C 09-RAG-Engine test; fi

clean:
	@echo "Cleaning build artifacts..."
	@rm -rf dist build *.egg-info target/
