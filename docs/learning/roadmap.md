# Learning roadmap

| Topic | Experiment or question |
| --- | --- |
| [RISC-V startup](computer-architecture/README.md) | Relate the linker map, ELF sections and disassembly to flash and RAM. |
| [GPIO, timers and interrupts](bare-metal/README.md) | Compare polling with an interrupt. Measure latency and explain shared state. |
| I²C and acquisition | Read the VEML7700 over I²C and report lux over USB serial. Exercise timeout and saturation paths. |
| Application design | Establish a superloop baseline. Delay transmission and observe what happens to sample timing. Try a nonblocking state machine. |
| Scheduling | Build the [educational RTOS](rtos/README.md) and compare it with established runtimes. |
| [Electrical design](circuit-analysis/README.md) | Progress from loaded dividers to RC filters, photodiodes, amplifiers and ADC inputs. Derive, simulate, build and measure. |
| Autonomous power | Profile wake, sample, transmit and sleep with the Power Profiler Kit II. Use energy per cycle to size the battery and solar supply. |
| Distributed sensing | Compare a bed with a reference node. Determine how clock drift, missing readings and network outages affect shade estimates. |

## How to work through a topic

1. Start with a physical mechanism or a concrete firmware problem. Ask for a prediction before revealing a worked solution when useful.
2. Derive the expected behavior. Explain units, assumptions, register operations and command flags as they arise.
3. Make one small change. Inspect the output together before introducing another abstraction. Provide a complete implementation when requested.
4. Compare the observation with the prediction. Record evidence, uncertainties and the next question.

[Learning backlog](backlog.md) · [Engineering notebook](../learning.md)
