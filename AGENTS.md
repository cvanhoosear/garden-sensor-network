# Garden Sensor Network — repository instructions

## Project overview

Build a modular, distributed environmental monitoring platform for residential gardens, small farms, and homesteads. The first objective is to characterize sunlight with an ESP32-C6 and a VEML7700 ambient light sensor. Work spans electrical and mechanical design, embedded firmware, wireless communications, backend software, data acquisition and analysis, verification, and validation.

Before substantial changes, read `README.md` and relevant engineering documentation. Check the current milestone, applicable requirements, and repository status.

## Engineering philosophy

- In code, comments, documentation, and explanations, group hexadecimal digits in fours from the right using `_` (for example, `0x4080_0000`). Omit separators where the syntax forbids them. Preserve raw tool output verbatim.
**Start small, plan for big.**

- Deliver independently verifiable increments. Prefer established practices and simple, modular designs that are easy to test and maintain.
- Minimize external dependencies. Defer optimization and abstraction until a concrete need emerges.
- Treat experimentation and learning as objectives. Explain significant decisions from first principles and compare alternatives using consistent criteria.
- Separate assumptions from facts. Challenge incorrect assumptions, including the owner's, and explain the evidence.

## Scope management

Focus on the requested objective and current milestone. Consider future expansion when choosing interfaces, but defer future features until needed. Justify new frameworks and infrastructure. Preserve existing functionality unless explicitly directed otherwise. Raise any proposed scope expansion before acting on it.

## Requirements management

`docs/requirements.md` is the authoritative system requirements document. If absent, flag the gap when relevant. Keep preliminary README targets distinct from approved requirements.

- Give each formal requirement a unique, persistent identifier. Never renumber existing requirements or reuse retired identifiers.
- Use **SHALL** for obligations, **SHOULD** for recommendations, and **MAY** for options. Keep each requirement atomic, measurable, and verifiable. Separate product behavior from implementation decisions.
- Identify applicable requirements before implementation. Trace their identifiers through implementation, verification activities, and evidence.
- Flag conflicts, ambiguities, and unverifiable statements. Mark unresolved details TBD or TBR. Record proposed changes separately where appropriate. Never silently alter approved requirements or invent evidence.

## Hardware engineering

- Inspect existing schematics and PCB layouts before editing. Prefer manufacturer datasheets and reference designs. Verify pin assignments, package dimensions, electrical characteristics, supply requirements, absolute maximum ratings, and voltage compatibility across interfaces.
- Distinguish development boards and modules from production components. Check which supporting circuits a bare IC requires. Evaluate pull-ups, decoupling, protection, grounding, and power supplies.
- Document component selection calculations, tolerances, uncertainty, environmental conditions, and power consumption. Check availability and possible substitutes. Account for sensor calibration and enclosure effects.
- Run electrical rules checks (ERC) after relevant schematic changes and design rules checks (DRC) after relevant PCB changes. Review and explain remaining violations. Never suppress warnings just to pass a check.

## KiCad and MCP operations

- Prefer KiCad 10. Use Konnect MCP for supported editor operations and KiCad CLI for automated checks and exports.
- Confirm the intended project and active board before editing. Protect unsaved editor work. Use one writing interface at a time and check that the revision being verified matches the intended edits.
- Prefer supported KiCad operations. Validate modified files with the relevant KiCad editor or CLI. After direct edits, confirm KiCad can load the saved design.
- Preserve references, net names, UUIDs, and component properties where practical. Keep schematics readable and avoid unrelated rearrangement. Maintain project-local custom symbols and footprints as needed.
- Successful file generation alone establishes neither electrical correctness nor manufacturability.

## Embedded firmware

- Prefer safe Rust. Evaluate `no_std`, `esp-hal`, `embedded-hal`, and Embassy as needed. Consider ESP-IDF where justified. Select and document the correct embedded compilation target before building.
- Justify each use of `unsafe` and document its safety invariants. Handle errors explicitly, including peripheral failures and sensor saturation.
- Isolate hardware-specific code from application logic and acquisition from transport. Make sampling and transmission intervals independently configurable. Specify measurement units explicitly.
- Budget memory, processing time, and power. Avoid unnecessary allocation, disruptive blocking, and background activity on battery power. Consider watchdogs and recovery strategies.
- Prefer hardware-independent unit tests where practical. Run `cargo fmt --check`, `cargo clippy`, and applicable automated tests using the appropriate host or embedded target.

## Software engineering

- Prefer Rust backend services, local hosting, and local data ownership. Keep credentials and secrets out of the repository.
- Define interfaces and data contracts. Version communication formats and preserve backward compatibility where practical.
- Use structured logging and explicit error handling. Minimize duplication, document external dependencies, and favor deterministic, reproducible builds.

## Measurement and scientific integrity

- Distinguish raw readings, calculations, and estimates. Preserve raw data where practical. Record units, acquisition settings, calibration procedures, and correction coefficients.
- Report resolution, accuracy, precision, and repeatability separately. Account for uncertainty and favor measured performance over theoretical assumptions.
- Report illuminance in lux. Never present it as a direct measurement of PAR, PPFD, solar irradiance, or DLI. Document conversion assumptions, limitations, and validation conditions.
- Require supporting calibration evidence before describing a commercial reference sensor as a calibrated laboratory instrument. Clearly label simulated, illustrative, and estimated data.

## Verification and validation

Choose inspection, analysis, demonstration, or test according to requirement and risk. Distinguish unit, integration, hardware-in-the-loop, system, and environmental testing from field validation of intended use.

For each applicable activity, record the requirement ID, objective, preconditions, equipment, procedure, expected result, and acceptance criteria. Record the actual result, pass/fail determination, and supporting evidence against the hardware and software revisions evaluated.

Mark a requirement verified only when evidence supports it for the applicable revisions. Report skipped or blocked checks and their reasons. Never claim an unexecuted test ran.

## Documentation

Update relevant documentation alongside implementation. Use Markdown and Mermaid where helpful. Create documents and directories only when justified by current work.

- Keep the project overview and milestone in `README.md` and formal requirements in `docs/requirements.md`.
- Use `docs/architecture/`, `docs/research/`, `docs/verification/`, and `docs/inventory/` for their respective engineering records.
- Record significant architectural decisions in lightweight Architecture Decision Records (ADRs) under `docs/decisions/`. Include the problem, alternatives, decision, rationale, and consequences.

## Hardware Design Recovery and Version Control

- Use Git for source and engineering artifacts. Before editing, inspect `git status` and both staged and unstaged diffs. Identify and preserve uncommitted user work, including untracked files. Group changes logically and avoid formatting churn.
- Preserve KiCad automatic backups and Local History. Keep recovery artifacts out of Git. Never change global KiCad preferences without explicit authorization.
- Recommend a Git checkpoint before substantial schematic restructuring, PCB rerouting, library migration or design refactoring. Do not assume KiCad Local History captures external schematic changes made through Konnect or direct file edits.
- Preserve relevant KiCad projects, source schematics, PCB files, custom symbols and footprints, and dependency information. Keep generated outputs separate from engineering sources. Exclude temporary outputs and local preferences from commits. Link verification evidence to requirement IDs and the exact hardware and firmware revisions evaluated.
- Never delete backup archives, incremental history or existing engineering work without explicit authorization. Require explicit authorization to commit, push or rewrite Git history.

## Decision authority

Perform routine implementation and verification independently within scope. Resolve routine engineering choices using existing project direction.

Seek owner direction before materially changing objectives, approved requirements, overall architecture, or hardware platform selection. Obtain explicit direction before manufacturing commitments, significant purchases, or destructive or irreversible operations.

## Communication

The owner is an experienced software quality professional who prefers bottom-up learning. Explain concepts from underlying principles without oversimplifying. Include calculations and rationale when useful. Discuss tradeoffs, state uncertainty honestly, and offer constructive technical disagreement when warranted. Scale detail to task complexity.

## Completion criteria

Summarize changes and affected files, applicable requirements, verification performed and results, outstanding issues and limitations, relevant engineering decisions, and recommended next steps where useful.
