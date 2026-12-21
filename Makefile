CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3530-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3530 demo
grafico:
	./bin/ara3530 grafico assets/grafico.svg
serve:
	./bin/ara3530 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3530 demo
	./bin/ara3530 grafico /tmp/ara3530-grafico.svg
	diff assets/grafico.svg /tmp/ara3530-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3530-bin
clean:
	rm -f bin/ara3530-bin
