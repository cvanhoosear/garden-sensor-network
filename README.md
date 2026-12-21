# Garden Sensor Network

Garden Sensor Network is a planned modular, low-power environmental monitoring platform for residential gardens, small farms, and homesteads. Its first goal is to map how sunlight changes across a garden in Davis, California, so gardeners can choose crops, decide where to plant them, and plan for seasonal shade.

The long-term goal is a network of autonomous, solar-powered stations covering multiple acres. A self-hosted Linux system will collect, store, analyze, and visualize readings while keeping data under local control.

## Project status

**Phase 0 — Equipment and component inventory.** The development environment is substantially established. Hardware validation has yet to begin.

| Status | Scope |
| --- | --- |
| Implemented | No operational sensor or network functionality yet |
| In progress | Equipment inventory and development environment setup |
| Planned | USB bench prototype, distributed sensing, local dashboards, autonomous power, outdoor trials, and custom hardware |
| Research | Alternative light sensors, calibration, sunlight estimation, wireless protocols, and low-power techniques |

### Current milestone

Complete Phase 0 by accounting for the equipment needed to build and test the first prototype.

- [ ] Inventory laboratory equipment and electronic components.
- [ ] Identify reusable boards, sensors, and test equipment.
- [ ] Finish setting up and checking the development tools.
- [ ] List necessary purchases against the prototype and test needs.

## Motivation and intended capabilities

The initial garden in Davis, California (USDA growing zone 9a), has three raised beds. One receives sunlight year-round, while two experience winter shading. Fruit trees, berry plants, and understory plantings add shade that changes as vegetation grows. A permanent location with unobstructed solar exposure will provide a comparison point.

The first field deployment is envisioned as one node per bed and a fourth at the reference location. Comparing readings taken at the same time should help distinguish local shade from changes in cloud cover.

The project aims to answer three questions.

- **Where and when does direct sun reach each bed?** Track light intensity throughout the day, estimate daily direct sunlight duration, and characterize shadow movement and duration.
- **How does exposure change over time?** Compare locations against the reference, identify seasonal and historical trends, and assess the effects of canopy development.
- **What should grow where?** Use exposure histories and garden sunlight heat maps to inform crop suitability and planting recommendations.

### What a light reading means

The VEML7700 measures **illuminance in lux**, weighted for human vision. Direct sunlight duration must be estimated from observations such as time-aligned garden and reference readings. The classification method needs validation against observed sun and shade.

**Photosynthetically active radiation (PAR)** describes the light spectrum used for photosynthesis. **Photosynthetic photon flux density (PPFD)** counts photons in that band arriving per unit area per second (µmol m⁻² s⁻¹). **Daily light integral (DLI)** integrates PPFD over a day (mol m⁻² day⁻¹).

The VEML7700 does not directly measure PAR or PPFD. A lux-based PPFD estimate depends on the light spectrum and requires independent validation. Any DLI calculated from estimated PPFD must also be labeled as an estimate.

## Engineering philosophy

**Start small, plan for big.**

- Add complexity incrementally. Prefer simple, maintainable solutions and defer optimization and abstraction until measurements justify them.
- Treat experimentation and learning as project objectives. Test assumptions and define measurable acceptance criteria for each phase.
- Keep hardware and software modular. Favor open standards and open-source tools where practical, minimize dependencies, and avoid vendor lock-in.
- Keep data locally owned and accessible without mandatory cloud services or subscriptions.
- Version hardware, firmware, software, and engineering documentation together. Record significant decisions and their rationale.

## System architecture

The proposed architecture separates measurement acquisition from transport. A node should be able to sample a sensor and report its value and validity through USB before any wireless stack is selected. Distributed readings will also need a node identity and a measurement time so the backend can compare locations even when transmissions are batched.

### Long-term design

```mermaid
flowchart LR
    subgraph Field
        R[Sun reference node]
        G[Garden nodes]
    end
    R --> L[Direct IP or gateway]
    G --> L
    subgraph Linux homelab
        I[Local ingestion] --> S[(Time-series storage)]
        S --> A[Historical analysis]
        S --> D[Dashboards]
        A --> D
    end
    L --> I
```

### Phase 1 prototype

```mermaid
flowchart LR
    PC[Linux workstation] -->|USB-C power and programming| MCU[XIAO ESP32-C6]
    subgraph Solderless breadboard
        MCU <-->|I2C| ALS[VEML7700]
    end
    MCU -->|USB serial readings and errors| PC
```

### Hardware

All selections are preliminary. The preferred first board is the **Seeed Studio XIAO ESP32-C6**. Its RISC-V architecture, low-power coprocessor, and support for multiple wireless technologies make it a candidate for both bench experiments and later autonomous nodes.

The first sensor is a VEML7700 digital ambient light sensor connected over I2C. USB-C supplies power and serial communication during development. Later hardware investigations include the following.

- **Power** — Rechargeable batteries, small photovoltaic panels, solar charge management, battery monitoring, and low-quiescent-current regulation.
- **Electronics** — Custom printed circuit boards, modular sensor interfaces, and replaceable, serviceable components.
- **Field installation** — Weather-resistant, UV-resistant enclosures and adjustable mounts that allow sensors to be relocated.

### Firmware and software

These are candidates for evaluation. The backend should run in an existing self-hosted Linux homelab.

| Layer | Proposed approach |
| --- | --- |
| Firmware | Bare-metal Rust with `no_std` and `esp-hal` where practical. Evaluate Embassy if asynchronous tasks justify it. |
| Acquisition | Keep sensor configuration, sampling, saturation detection, and error reporting independent of transport. |
| Ingestion | Rust services with MQTT or CoAP as candidate application protocols. |
| Storage | PostgreSQL for persistent readings, with TimescaleDB as an optional time-series extension. |
| Visualization | Start with Grafana dashboards. Consider an Angular frontend for custom garden views. |

### Communication options

Phase 1 needs only USB serial. Later experiments will determine which links justify support.

| Technology | Intended evaluation |
| --- | --- |
| USB serial | Initial measurements, bench capture, and diagnostics |
| ESP-NOW | Early wireless experiments between nodes |
| Wi-Fi | Direct IP connectivity to the homelab |
| Thread | Preferred candidate to investigate for low-power residential IPv6 mesh networking |
| Bluetooth Low Energy | Optional provisioning and diagnostics |
| LoRa | Optional long-range links for farms and larger homesteads |

## Sensor research

Start with the VEML7700 as a comparative baseline. It is not a laboratory-calibrated reference instrument. The outdoor reference node provides a common exposure comparison, while absolute accuracy requires a suitable calibrated instrument.

| Approach | Research objective |
| --- | --- |
| VEML7700 digital sensor | Characterize illuminance readings across shade and full sun, including saturation. |
| Photoresistor | Compare a voltage divider and analog-to-digital converter (ADC) with the digital baseline. |
| Photodiode | Design and characterize a transimpedance amplifier, signal conditioning, and ADC path. |
| Possible future PAR sensor | Investigate direct measurement of photon flux density in the PAR band. |

Compare accuracy, precision, repeatability, inter-device consistency, linearity, dynamic range, and saturation behavior. Also evaluate temperature sensitivity, power consumption, calibration needs, manufacturing cost, and long-term environmental stability.

## Preliminary engineering targets

These objectives guide experiments. All require validation and may change before requirements are finalized. No performance or protection rating has been verified.

| Metric | Preliminary objective |
| --- | --- |
| Sampling interval | Configurable, nominally 60 seconds |
| Transmission interval | Configurable, nominally 5 minutes |
| Inter-node measurement variation after calibration | ≤ 5% |
| Repeatability under stable conditions | ≤ 2% variation |
| Average autonomous node current | < 1 mA |
| Autonomy without meaningful solar input | ≥ 14 days |
| Enclosure protection | IP65 design target |
| Initial field deployment | 4 sensor nodes |
| Long-term scale | 50 or more sensor nodes |

## Development roadmap

Phase 0 is current. Phases 1–10 are planned, with scope subject to experimental results.

| Phase | Work and evidence sought |
| --- | --- |
| 0 — Equipment and component inventory | Inventory equipment and parts, identify reusable hardware, establish the environment, and identify purchases. |
| 1 — Basic sensor acquisition | Capture illuminance from one USB-powered ESP32-C6 and one VEML7700 on a breadboard using Rust, I2C, and USB serial. |
| 2 — Comparative sensor development | Add a photoresistor circuit, compare analog and digital readings, and develop calibration and characterization methods. |
| 3 — Distributed sensor network | Add a second node, assign unique identities, compare wireless protocols, and measure synchronization error and packet delivery. |
| 4 — Data collection and visualization | Ingest readings locally, persist time series, and verify dashboards and historical queries against captured data. |
| 5 — Custom analog sensor development | Select and characterize photodiodes, simulate and build a transimpedance amplifier, evaluate conditioning and ADC performance, and compare with commercial sensors. |
| 6 — Low-power operation | Measure current across operating states, investigate the low-power coprocessor, implement sleep and wake strategies, derive an energy budget, and introduce battery power. |
| 7 — Solar power | Size panels, develop charging and battery management, and compare generated and consumed energy under realistic conditions, including shade. |
| 8 — Environmental field testing | Develop enclosures and mounts, evaluate durability, deploy reference and garden nodes, and collect seasonal measurements. |
| 9 — Custom hardware | Design PCBs in KiCad, optimize part count, reliability, and cost, run electrical and design rule checks, and prepare manufacturing and assembly documentation. |
| 10 — Platform expansion | Evaluate additional environmental sensors, long-range deployments, and integrations based on field needs. |

## Verification strategy

Define measurable acceptance criteria before each phase. Record the setup, hardware and firmware revisions, test conditions, raw observations, and results so another person can repeat the experiment. Keep detailed specifications, calculations, and formal requirements in separate documentation as the project develops.

### Phase 1 acceptance criteria

- [ ] Firmware builds successfully with the Rust toolchain.
- [ ] Firmware can be programmed onto the development board.
- [ ] The VEML7700 is detected over I2C.
- [ ] The node acquires valid illuminance readings in lux.
- [ ] Measurements are transmitted over USB serial.
- [ ] Bench testing supports one-second sampling intervals.
- [ ] Sensor saturation and communication errors are explicitly reported and distinguishable from valid readings.
- [ ] A Linux workstation can capture the measurement stream.

### Later verification

- **Sensors** — Repeat measurements under stable illumination and compare colocated devices across light levels before and after calibration. Define the variation statistic, usable range, and test conditions before evaluating percentage targets.
- **Network and storage** — Compare sample times, sent and received packet counts, and stored records. Check that gaps remain visible in historical views.
- **Power and field operation** — Measure complete sleep, sampling, and transmission cycles. Test battery endurance without meaningful solar input, then compare solar yield with consumption at sunny and shaded sites. Verify enclosure protection separately from seasonal field observations.

## Development environment

| Area | Current environment |
| --- | --- |
| Workstation | Debian GNU/Linux 13 (Trixie) |
| Electronics design | KiCad 10.0.8, KiCad CLI, and KiCad IPC API |
| Development and version control | Rust, Cargo, and Git |
| AI-assisted engineering | OpenAI Codex CLI and Konnect-EDA MCP integration |

AI-assisted engineering is part of the workflow. Hardware and software changes must remain reviewable, reproducible, and independently verifiable.

## Future expansion

Potential additions include soil moisture and temperature, ambient temperature, relative humidity, rainfall, broader weather monitoring, irrigation monitoring, and other agricultural sensors. Larger properties may warrant long-range communication. Integration with Homestead Parcel Insight (HPI) remains exploratory.
