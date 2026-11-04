NASM := nasm
QEMU := qemu-system-i386
QEMU_OPTS := -m 32 -boot a
DRIVE := -drive if=floppy,format=raw,file=

.PHONY: all check run1 run2-ops run2-laco debug1 debug2-ops debug2-laco clean

all: bin/atividade1.img bin/operacoes.img bin/laco.img

bin:
	mkdir -p bin

bin/atividade1.bin: atividade1/atividade1.asm | bin
	$(NASM) -f bin -l bin/atividade1.lst -o $@ $<

bin/operacoes.bin: atividade2/operacoes.asm | bin
	$(NASM) -f bin -l bin/operacoes.lst -o $@ $<

bin/laco.bin: atividade2/laco.asm | bin
	$(NASM) -f bin -l bin/laco.lst -o $@ $<

bin/%.img: bin/%.bin
	cp $< $@
	truncate -s 1474560 $@

check: all
	python3 scripts/verificar_binarios.py

run1: bin/atividade1.img
	$(QEMU) $(QEMU_OPTS) $(DRIVE)$< -monitor stdio

run2-ops: bin/operacoes.img
	$(QEMU) $(QEMU_OPTS) $(DRIVE)$< -monitor stdio

run2-laco: bin/laco.img
	$(QEMU) $(QEMU_OPTS) $(DRIVE)$< -monitor stdio

# Usa GDB remoto, acessivel apenas a partir do proprio Ubuntu.
debug1: bin/atividade1.img
	$(QEMU) $(QEMU_OPTS) $(DRIVE)$< -S -gdb tcp:127.0.0.1:1234

debug2-ops: bin/operacoes.img
	$(QEMU) $(QEMU_OPTS) $(DRIVE)$< -S -gdb tcp:127.0.0.1:1234

debug2-laco: bin/laco.img
	$(QEMU) $(QEMU_OPTS) $(DRIVE)$< -S -gdb tcp:127.0.0.1:1234

clean:
	rm -rf bin
