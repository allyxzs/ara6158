CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6158
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6158 demo
grafico:
	./bin/ara6158 grafico assets/grafico.svg
serve:
	./bin/ara6158 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6158 demo
	./bin/ara6158 grafico /tmp/ara6158-grafico.svg
	diff assets/grafico.svg /tmp/ara6158-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6158-bin
clean:
	rm -f bin/ara6158
