# Cobra's Arc (Dinamic, 1986, MSX) - desensamblado
#
# Una cinta con seis ficheros BIN y ningun cargador en ASCII: se carga con BLOAD"CAS:",R. Dos de los seis son programas en BASIC
# tokenizados -el cargador y las reglas de la aventura- que una rutina baja a 0x8000; los demas son codigo, textos y dibujos.
# tools/modulos.py los parte en nueve trozos, cada uno con el org donde se ejecuta o se usa.
#
# `make` saca los bloques, traza, genera los listados, los ensambla y monta con ellos la cinta entera, que tiene que salir
# identica a la original. La cinta no se distribuye: hace falta en la raiz como cobrasarc.tsx.

TSX   := cobrasarc.tsx
SHA   := 06d23aa9f73fc6a73785c446d45b8d037fadb7fe761b194d75fa93a64e7fcd86
WORK  = work
SYMS  := $(WORK)/msx.sym
PY    ?= python3
# Imagenes, GIF, sonido y emulador: PIL, numpy y lameenc
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
# La ROM de un MSX1 europeo para el emulador; no se distribuye
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
export MSX_BIOS WORK
SALIDA ?= $(WORK)/web

Z80   := cargador_mueve segm pantalla datos datos_mueve codigo juego_mueve
BAS   := cargador juego
MODS  := $(BAS) $(Z80)

ORG_cargador_mueve := 0x9081
ORG_segm           := 0x9000
ORG_pantalla       := 0x8800
ORG_datos          := 0x009B
ORG_datos_mueve    := 0xD265
ORG_codigo         := 0xCC00
ORG_juego_mueve    := 0xA094

.PHONY: all cinta trace listado verify sanity densidad test test_juego imagenes gif sonidos solucion cotejo

all: listado verify sanity test

cinta: $(WORK)/.extraido
$(WORK)/.extraido: tools/tsx_parse.py tools/prepara.py tools/modulos.py
	@if [ ! -f $(TSX) ]; then echo "  Falta $(TSX), que este repositorio NO distribuye: Cobra's Arc (Dinamic, 1986), MSX."; \
	  echo "  sha256: $(SHA)"; exit 1; fi
	@echo "$(SHA) *$(TSX)" | sha256sum -c -
	@mkdir -p $(WORK)
	$(PY) tools/tsx_parse.py $(TSX) $(WORK)/cinta --manifest >/dev/null
	$(PY) tools/prepara.py
	@touch $@

$(WORK)/%.trace.json: src/%.entries src/%.nocode tools/z80trace.py $(WORK)/.extraido
	$(PY) tools/z80trace.py $(WORK)/$*.raw $(ORG_$*) src/$*.entries $(WORK)/$* src/$*.nocode >/dev/null

trace: $(Z80:%=$(WORK)/%.trace.json)

$(Z80:%=src/%.asm): src/%.asm: $(WORK)/%.trace.json src/%.notes tools/mkasm.py
	$(PY) tools/mkasm.py $(WORK)/$*.raw $(ORG_$*) $(WORK)/$*.trace.json src/$*.notes $(SYMS) $@ \
	  "COBRA'S ARC (Dinamic, 1986, MSX) - $$($(PY) tools/modulos.py $*)"

$(BAS:%=src/%.asm): src/%.asm: src/%.lineas tools/basic.py $(WORK)/.extraido
	$(PY) tools/basic.py genera $* $@

listado: $(MODS:%=src/%.asm)

# Cada listado da su trozo, y con los nueve se monta la cinta.
verify: listado
	@for m in $(MODS); do sh tools/verify_build.sh src/$$m.asm $(WORK)/$$m.raw 0 sin $(WORK) >$(WORK)/verify.log || { cat $(WORK)/verify.log; exit 1; }; \
	  echo "  $$m: reproducible byte a byte"; done
	@$(PY) tools/monta_cinta.py

sanity: listado
	@echo "== ningun byte declarado como datos puede salir como codigo"
	@for m in pantalla datos codigo; do $(PY) tools/check_trace.py $(WORK)/$$m.trace.json src/$$m.nocode || exit 1; done
	@$(PY) tools/check_datos_como_codigo.py $(WORK) src
	@echo "== ningun punto de entrada puede caer dentro de una zona de datos"
	@for m in $(Z80); do $(PY) tools/check_entradas.py src/$$m.entries src/$$m.notes src/$$m.nocode || exit 1; done
	@echo "== ningun comentario fuera de sitio, y ninguna rutina llamada sin nombre"
	@for m in $(Z80); do $(PY) tools/check_notas.py src/$$m.notes src/$$m.asm || exit 1; $(PY) tools/sin_bautizar.py src/$$m.asm | head -1; done
	@echo "== ni un byte de la cinta sin asignar"
	@$(PY) tools/presupuesto.py $(WORK) src

densidad:
	@for m in $(Z80); do echo "== $$m"; $(PY) tools/densidad.py src/$$m.asm; done

# Las dos tandas: la primera solo necesita la cinta; la segunda, el emulador (gcc) y la ROM de un MSX1 (MSX_BIOS).
test: verify
	$(PY) -m unittest tests.test_listado
	$(PYIMG) -m unittest tests.test_juego

test_juego:
	$(PYIMG) -m unittest tests.test_juego -v

solucion: $(WORK)/.extraido
	$(PYIMG) tools/explora.py

cotejo: $(WORK)/.extraido
	$(PYIMG) tools/coteja.py todo

imagenes: $(WORK)/.extraido
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes

gif: $(WORK)/.extraido
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

sonidos: $(WORK)/.extraido
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
