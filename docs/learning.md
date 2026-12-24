# Garden Sensor Network engineering notebook

Build a low-power network that maps sunlight across garden beds. Learn enough to explain the path from light hitting a sensor to a timestamped reading on the local server.

Use the [README](../README.md) for the current product milestone, [system requirements](requirements.md) for requirement status, and [AGENTS.md](../AGENTS.md) for engineering practices. This notebook tracks learning. Its experiments are proposals and do not change product requirements.
## Where to resume

**Firmware** — We have been inspecting the Rust ELF image, its entry point and `.bss`. Next, use the actual linker script and disassembly to trace execution from the entry symbol to the first Rust function. Identify who initializes the stack, copies `.data` and clears `.bss`. Record what the build proves and what still needs a board.

**Circuits** — We have been working through a voltage divider and its Thévenin equivalent. Next, predict the loaded voltage, check it in SPICE and measure it on the bench. Keep the resistor values, tolerances and instrument loading with the results.
## Learning

[Roadmap](learning/roadmap.md) · [Backlog](learning/backlog.md) · [Educational RTOS](learning/rtos/README.md)

## Engineering records

- [System architecture](architecture/README.md)
- [Architecture decisions](decisions/README.md)
- [Electrical design](electrical/README.md)
- [Firmware](firmware/README.md)
- [Experiments](experiments/README.md)
- [Requirements support](requirements/README.md)
- [Verification](verification/README.md)

## Session record

Append a short entry after a meaningful experiment. Link supporting files or commits so another session can reproduce the result. Put significant design decisions in `docs/decisions/` and verification evidence in `docs/verification/`.

### YYYY-MM-DD — Topic

- **Question and prediction** —
- **Setup and revisions** —
- **Procedure and acceptance criteria** —
- **Observations and evidence** —
- **Conclusion and remaining uncertainty** —
- **Next step** —
