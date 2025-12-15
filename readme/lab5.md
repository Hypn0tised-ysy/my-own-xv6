# 总结

wait_lock ：
- 设置父子关系时调用，因为fork, wait, exit 都会修改proc->parent，所以需要加锁防止多个cpu修改进程的父子关系
- 顺序：先获取wait_lock再获取进程的lock，固定该顺序避免死锁
- 在父进程决定sleep时必须获取wait_lock,以及子进程决定exit之前必须获取wait_lock，避免==lost wakeup==

如何实现进程机制

进程的生命周期：
unused used runnable running sleeping zombie 
进程通过数组==进程表==统一管理
初始化状态为unused

在`allocproc`中，为unused的进程槽分配pid、分配trapframe，创建页表，创建上下文（将ra设置成forkret，sp设置为内核栈对应位置），此时进程槽状态为used

在`userinit fork`等函数中，进程状态转变为runnable

由`scheduler`负责进程的调度，scheduler会一直遍历进程表，从中选择状态为runnable的进程，将该进程的context与当前cpu维护的context进行交换，这样进程context的ra就会加载到寄存器中，程序跳到进程的指定代码进行执行，当进程通过`yield`函数让出cpu资源，进程状态转变为runnable，调用`sched`，将当前进程的context与cpu的context交换，这样程序重新跳转到`scheduler
,继续进程的调度

进程通过`sleep`函数让出cpu资源，进入sleeping状态

进程通过`kexit`释放占有的资源->cwd,文件描述符，填写退出状态字段，进入zombie状态，等待父进程将资源彻底回收

父进程调用`kwait`找到处于zombie状态的子进程，获取其退出状态`xstate`，释放子进程`proc`结构体的各个字段，释放页表等等