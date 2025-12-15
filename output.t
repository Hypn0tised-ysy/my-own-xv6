qemu-system-riscv64  -machine virt -bios none -kernel kernel/kernel -m 128M -smp 1 -nographic -global virtio-mmio.force-legacy=false -drive file=fs.img,if=none,format=raw,id=x0 -device virtio-blk-device,drive=x0,bus=virtio-mmio-bus.0
timerinit called
now time is 27475
set stimecmp to 1026883

[36mxv6 kernel is booting~~~
[0m
end is 0x00000000800165c8
PHYSTOP is 0x0000000088000000
kinit called
satp = 0x0
kernel_pagetable = 0x0000000000000000
PHYSTOP = 0x0000000088000000
freerange:pa_start: 0x00000000800165c8 
freerange:pa_end: 0x0000000088000000 
freerange completed
kinit completed
trapinithart called
PLIC init called
PLIC hart init called
clockintr:ticks 1

scheduler next round: 
found runnable proc: pid 1
forkret called
first proc:
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
fsinit finished:
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
sleep called from 1
back to scheduler
scheduler next round: 
scheduler next round: 
scheduler next round: 
scheduler next round: 
found runnable proc: pid 1
kexec finished:
prepare_return finished:
set satp finished:
init: starting sh
sleep called from 1
back to scheduler
scheduler next round: 
found runnable proc: pid 2
forkret called
prepare_return finished:
set satp finished:
initclockintr:ticks 2
time to yield
yield called from proc: 2
panic: sched p->lock
QEMU: Terminated
