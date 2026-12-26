CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4506-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4506 demo
grafico:
	./bin/ara4506 grafico assets/grafico.svg
serve:
	./bin/ara4506 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4506 demo
	./bin/ara4506 grafico /tmp/ara4506-grafico.svg
	diff assets/grafico.svg /tmp/ara4506-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4506-bin
clean:
	rm -f bin/ara4506-bin
