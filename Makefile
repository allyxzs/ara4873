CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4873-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4873 demo
grafico:
	./bin/ara4873 grafico assets/grafico.svg
serve:
	./bin/ara4873 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4873 demo
	./bin/ara4873 grafico /tmp/ara4873-grafico.svg
	diff assets/grafico.svg /tmp/ara4873-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4873-bin
clean:
	rm -f bin/ara4873-bin
