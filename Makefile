TYPST ?= typst

.PHONY: all clean

all:
	@mkdir -p preview
	@for d in templates/*/; do \
		name=$$(basename $$d); \
		echo "compile $$name"; \
		$(TYPST) compile $$d/main.typ preview/$$name.pdf || exit 1; \
	done

clean:
	rm -rf preview
