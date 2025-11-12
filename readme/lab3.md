# 总结
实现虚拟内存机制：
- 物理内存分配
- 页表管理

特权级设置：
当cpu上电之后，其会运行于machine mode
我们需要设置一些寄存器，使得
- 内核运行于supervisor mode
- 允许内核访问所有物理内存，权限为RWX-read/write/execute

建立虚拟内存需要以下步骤
- 从kernel text段到PHYSTOP部分的物理内存，需要全部释放
- 建立内核页表的映射关系
	- kerenl的text段
	- text末尾到PHYSTOP段
	- 硬件设备的映射区域
	- TODO:trampoline等
- 将内核页表写入`satp`寄存器，启用虚拟内存

为了构建页表
需要以下机制：
- 给定virtual address，从根页表一步步索引到页表项
- 空闲页的管理和分配：freelist、struct run
- 给定页表，virtual address,physical address,将映射添加到页表中