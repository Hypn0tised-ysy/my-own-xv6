K = kernel

OBJS = \
  $K/entry.o\
  $K/start.o\
  $K/printf.o\
  $K/console.o\
  $K/string.o\
  $K/vm.o\
  $K/kalloc.o\
  $K/assert.o\
  $K/uart.o

# ======================================================
# 工具链自动检测
# ======================================================
ifndef TOOLPREFIX
TOOLPREFIX := $(shell if riscv64-unknown-elf-objdump -i 2>&1 | grep 'elf64-big' >/dev/null 2>&1; \
	then echo 'riscv64-unknown-elf-'; \
	elif riscv64-elf-objdump -i 2>&1 | grep 'elf64-big' >/dev/null 2>&1; \
	then echo 'riscv64-elf-'; \
	elif riscv64-linux-gnu-objdump -i 2>&1 | grep 'elf64-big' >/dev/null 2>&1; \
	then echo 'riscv64-linux-gnu-'; \
	elif riscv64-unknown-linux-gnu-objdump -i 2>&1 | grep 'elf64-big' >/dev/null 2>&1; \
	then echo 'riscv64-unknown-linux-gnu-'; \
	else echo "***" 1>&2; \
	echo "*** Error: Couldn't find a riscv64 GCC/binutils toolchain." 1>&2; \
	echo "*** Try:  make TOOLPREFIX=riscv64-unknown-elf-"; \
	exit 1; fi)
endif

# ======================================================
# 编译器 / 工具定义
# ======================================================
QEMU = qemu-system-riscv64
MIN_QEMU_VERSION = 7.2

CC = $(TOOLPREFIX)gcc
LD = $(TOOLPREFIX)ld
OBJCOPY = $(TOOLPREFIX)objcopy
OBJDUMP = $(TOOLPREFIX)objdump

CFLAGS = -Wall -O -fno-omit-frame-pointer -ggdb -gdwarf-2
CFLAGS += -mcmodel=medany -ffreestanding -fno-common -nostdlib
CFLAGS += -fno-builtin -I.

LDFLAGS = -z max-page-size=4096

# ======================================================
# 目标规则
# ======================================================

$K/kernel: $(OBJS) $K/kernel.ld
	$(LD) $(LDFLAGS) -T $K/kernel.ld -o $K/kernel $(OBJS)
	$(OBJDUMP) -S $K/kernel > $K/kernel.asm
	$(OBJDUMP) -t $K/kernel | sed '1,/SYMBOL TABLE/d; s/ .* / /; /^$$/d' > $K/kernel.sym

$K/%.o: $K/%.S
	$(CC) $(CFLAGS) -c -o $@ $<

clean:
	rm -f $K/*.o $K/kernel $K/kernel.asm $K/kernel.sym

# ======================================================
# QEMU 启动配置
# ======================================================
GDBPORT = $(shell expr `id -u` % 5000 + 25000)
QEMUGDB = $(shell if $(QEMU) -help | grep -q '^-gdb'; then echo "-gdb tcp::$(GDBPORT)"; else echo "-s -p $(GDBPORT)"; fi)
CPUS := 1

QEMUOPTS = -machine virt -bios none -kernel $K/kernel -m 128M -smp $(CPUS) -nographic
QEMUOPTS += -global virtio-mmio.force-legacy=false

qemu: check-qemu-version $K/kernel
	$(QEMU) $(QEMUOPTS)

qemu-gdb: $K/kernel
	@echo "*** Now run 'riscv64-unknown-elf-gdb' in another terminal." 1>&2
	$(QEMU) $(QEMUOPTS) -S $(QEMUGDB)

QEMU_VERSION := $(shell $(QEMU) --version | head -n 1 | sed -E 's/^QEMU emulator version ([0-9]+\.[0-9]+)\..*/\1/')
check-qemu-version:
	@if [ "$(shell echo "$(QEMU_VERSION) >= $(MIN_QEMU_VERSION)" | bc)" -eq 0 ]; then \
		echo "ERROR: Need qemu version >= $(MIN_QEMU_VERSION)"; \
		exit 1; \
	fi