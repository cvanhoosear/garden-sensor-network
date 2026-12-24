# ADR-0001 — Separate Educational and Production Firmware

## Status

Accepted

## Date

2026-12-23

## Context

The Garden Sensor Network has two complementary objectives.

1. Develop a reliable, modular, low-power environmental
   monitoring platform.
2. Develop a first-principles understanding of embedded systems,
   computer architecture, electronics and operating systems.

Educational development includes implementing functionality
normally provided by established embedded frameworks and
runtime libraries.

Combining these objectives within a single firmware implementation
could introduce unnecessary complexity, development risk and
maintenance overhead into production firmware.

## Alternatives Considered

### Single firmware implementation

Maintain educational and production functionality within the
same application.

Advantages:

- Minimal duplication.
- Shared development effort.

Disadvantages:

- Increased production complexity.
- Experimental changes may destabilize production firmware.
- Educational objectives may influence production architecture
  unnecessarily.

### Separate repositories

Maintain independent repositories for educational and
production development.

Advantages:

- Strong isolation.
- Independent development lifecycles.

Disadvantages:

- Additional repository administration.
- More complicated code sharing.
- Fragmented engineering documentation.

### Shared repository with independent applications

Maintain educational and production applications as separate
packages within a shared Cargo workspace.

Advantages:

- Independent build configurations.
- Shared hardware and documentation.
- Reusable libraries and development tools.
- Isolation of experimental implementations.

Disadvantages:

- Additional workspace configuration.
- Potential duplication of implementation effort.

## Decision

Maintain educational and production firmware as independent
applications within the same repository and Cargo workspace.

Production firmware resides under `firmware/`.

Educational implementations reside under `experiments/`.

Educational implementations may include:

- Bare-metal startup routines.
- Custom linker scripts.
- Memory initialization.
- Interrupt and exception handling.
- Peripheral drivers.
- Scheduling algorithms.
- Context switching.
- An experimental real-time operating system.

Production firmware should favor established, maintained
libraries and frameworks when appropriate.

The production scheduling architecture remains an open decision.

## Rationale

This approach supports first-principles learning while preserving
the ability to make production engineering decisions based on
system requirements, reliability, maintainability, power
consumption and measured performance.

## Consequences

- Educational applications maintain independent build settings.
- Experimental code may evolve independently of production code.
- Shared libraries may be introduced when justified by reuse.
- Experimental implementations require appropriate verification
  before adoption into production.
- Learning objectives and experimental results are documented
  separately from production requirements and verification.

## Related Documentation

- [Learning Roadmap](../learning/roadmap.md)
- [Learning Backlog](../learning/backlog.md)

## Implementation Evidence

- [Initial bare-metal startup implementation](https://github.com/cvanhoosear/garden-sensor-network/commit/a0186bf)
- [Separation of educational firmware](https://github.com/cvanhoosear/garden-sensor-network/commit/c499bc6)
