# Garden Sensor Network engineering notebook

Build a low-power network that maps sunlight across garden beds. Learn enough to explain the path from light hitting a sensor to a timestamped reading on the local server.

Use the [README](../README.md) for the current product milestone, [system requirements](requirements.md) for requirement status, and [AGENTS.md](../AGENTS.md) for engineering practices. This notebook tracks learning. Its experiments are proposals and do not change product requirements.

## Where to resume

**Firmware** — We have been inspecting the Rust ELF image, its entry point and `.bss`. Next, use the actual linker script and disassembly to trace execution from the entry symbol to the first Rust function. Identify who initializes the stack, copies `.data` and clears `.bss`. Record what the build proves and what still needs a board.

**Circuits** — We have been working through a voltage divider and its Thévenin equivalent. Next, predict the loaded voltage, check it in SPICE and measure it on the bench. Keep the resistor values, tolerances and instrument loading with the results.

## How to work through a topic

1. Start with a physical mechanism or a concrete firmware problem. Ask for a prediction before revealing a worked solution when useful.
2. Derive the expected behavior. Explain units, assumptions, register operations and command flags as they arise.
3. Make one small change. Inspect the output together before introducing another abstraction. Provide a complete implementation when requested.
4. Compare the observation with the prediction. Record evidence, uncertainties and the next question.

## Learning roadmap

| Topic | Experiment or question |
| --- | --- |
| RISC-V startup | Relate the linker map, ELF sections and disassembly to flash and RAM. |
| GPIO, timers and interrupts | Compare polling with an interrupt. Measure latency and explain shared state. |
| I²C and acquisition | Read the VEML7700 over I²C and report lux over USB serial. Exercise timeout and saturation paths. |
| Application design | Establish a superloop baseline. Delay transmission and observe what happens to sample timing. Try a nonblocking state machine. |
| Scheduling | Build the educational RTOS below and compare it with established runtimes. |
| Electrical design | Progress from loaded dividers to RC filters, photodiodes, amplifiers and ADC inputs. Derive, simulate, build and measure. |
| Autonomous power | Profile wake, sample, transmit and sleep with the Power Profiler Kit II. Use energy per cycle to size the battery and solar supply. |
| Distributed sensing | Compare a bed with a reference node. Determine how clock drift, missing readings and network outages affect shade estimates. |

## Build a small educational RTOS

Keep this experiment separate from deployable firmware. The first goal is to explain exactly how two tasks can share one CPU and resume where each left off.

- [ ] Draw two task control blocks and stacks. Use the RISC-V calling convention to identify the state a cooperative switch must preserve.
- [ ] Start two tasks that explicitly yield. Trace stack pointers and verify that each task retains its own local counter.
- [ ] Add round-robin scheduling and a sleeping state. Show that a sleeping task does no work until its deadline.
- [ ] Introduce timer preemption. Explain what extra state an interrupt can disturb. Demonstrate progress when one task never yields.
- [ ] Pass measurements through a bounded queue. Exercise a full queue and document the chosen behavior.
- [ ] Explore critical sections, mutexes, priority inversion, stack usage and tickless idle as questions arise.

**Production decision remains open.** Compare the same acquisition workload under a superloop, cooperative scheduling and the educational kernel. Evaluate Embassy and esp-rtos together or separately as supported by the chosen drivers. Consider FreeRTOS or Zephyr if a concrete requirement warrants it. Check radio stack dependencies before selecting a runtime.

Hold board revision, build settings, sensor configuration and workload constant. Compare flash and RAM use, stack usage, sampling jitter, recovery after a stalled transfer and energy per sample. Define acceptance criteria before testing.

## Questions to revisit

- How closely must the reference and bed nodes sample to distinguish moving clouds from local shade?
- When does clock drift justify an external RTC or GPS synchronization?
- Which sensor interfaces need RS-485, and which wireless options fit the power budget?
- What metadata would let Homestead Parcel Insight interpret third-party readings?

## Session record

Append a short entry after a meaningful experiment. Link supporting files or commits so another session can reproduce the result. Put significant design decisions in `docs/decisions/` and verification evidence in `docs/verification/`.

### YYYY-MM-DD — Topic

- **Question and prediction** —
- **Setup and revisions** —
- **Procedure and acceptance criteria** —
- **Observations and evidence** —
- **Conclusion and remaining uncertainty** —
- **Next step** —
