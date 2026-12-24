# Build a small educational RTOS

Keep this experiment separate from deployable firmware. The first goal is to explain exactly how two tasks can share one CPU and resume where each left off.

- [ ] Draw two task control blocks and stacks. Use the RISC-V calling convention to identify the state a cooperative switch must preserve.
- [ ] Start two tasks that explicitly yield. Trace stack pointers and verify that each task retains its own local counter.
- [ ] Add round-robin scheduling and a sleeping state. Show that a sleeping task does no work until its deadline.
- [ ] Introduce timer preemption. Explain what extra state an interrupt can disturb. Demonstrate progress when one task never yields.
- [ ] Pass measurements through a bounded queue. Exercise a full queue and document the chosen behavior.
- [ ] Explore critical sections, mutexes, priority inversion, stack usage and tickless idle as questions arise.

**Production decision remains open.** Compare the same acquisition workload under a superloop, cooperative scheduling and the educational kernel. Evaluate Embassy and esp-rtos together or separately as supported by the chosen drivers. Consider FreeRTOS or Zephyr if a concrete requirement warrants it. Check radio stack dependencies before selecting a runtime.

Hold board revision, build settings, sensor configuration and workload constant. Compare flash and RAM use, stack usage, sampling jitter, recovery after a stalled transfer and energy per sample. Define acceptance criteria before testing.

[Learning roadmap](../roadmap.md)
