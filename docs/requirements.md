# Garden Sensor Network System Requirements Specification

| Document ID | Revision | Status | Approval Status | Verification Status |
| --- | --- | --- | --- | --- |
| GSN-SRS-001 | 0.1 | Draft | Pending | Not Verified |

### Revision history

| Revision | Date | Change |
| --- | --- | --- |
| 0.1 | 2026-12-21 | Initial baseline proposal for review across all roadmap phases. |

## 1. Introduction

This specification proposes a baseline for design, verification and field validation. It will evolve with characterization results. The project is in Phase 0. Hardware validation has not begun. No requirement has been approved or verified.

### Initial requirements summary

**101 proposed requirements.** Each counts once per dimension. Priority and phase allocations are proposed planning decisions.

| Category | Code | Count |
| --- | --- | --- |
| System-Level | SYS | 10 |
| Sensor and Measurement | SEN | 17 |
| Hardware | HWR | 10 |
| Firmware | FWR | 11 |
| Communication | COM | 9 |
| Data Management | DAT | 9 |
| Power Management | PWR | 9 |
| Environmental and Mechanical | ENV | 8 |
| Reliability and Maintainability | REL | 6 |
| Security | SEC | 4 |
| Verification and Validation | VER | 8 |

| Priority | Count |
| --- | --- |
| P1 | 69 |
| P2 | 29 |
| P3 | 3 |

| Phase | [README roadmap](../README.md#development-roadmap) | Count |
| --- | --- | --- |
| 0 | Equipment and component inventory | 3 |
| 1 | Basic sensor acquisition | 21 |
| 2 | Comparative sensor development | 8 |
| 3 | Distributed sensor network | 19 |
| 4 | Data collection and visualization | 14 |
| 5 | Custom analog sensor development | 1 |
| 6 | Low-power operation | 8 |
| 7 | Solar power | 4 |
| 8 | Environmental field testing | 15 |
| 9 | Custom hardware | 7 |
| 10 | Platform expansion | 1 |

### Phase 1 — 21 requirements

- GSN-SYS-001
- GSN-SEN-001, GSN-SEN-002, GSN-SEN-004, GSN-SEN-005, GSN-SEN-007
- GSN-HWR-001, GSN-HWR-002, GSN-HWR-003, GSN-HWR-005, GSN-HWR-006, GSN-HWR-008
- GSN-FWR-001, GSN-FWR-002, GSN-FWR-003, GSN-FWR-004, GSN-FWR-005, GSN-FWR-006, GSN-FWR-011
- GSN-VER-003, GSN-VER-004

The bench milestone covers a Rust build, wired programming, USB-powered I2C acquisition, nominal one-second sampling, explicit error and saturation reporting, and Linux serial capture. Phase 0 repository and evidence controls continue throughout. Wireless delivery, production security, outdoor saturation trials, local backend storage and autonomy are outside bench acceptance.

## 2. Scope

The system covers sensor nodes, their power and mechanical assemblies, communications, local ingestion, storage and analysis. The initial use case is sunlight characterization in Davis, California. Expansion to other environmental quantities and larger properties follows the roadmap. Crop recommendations and irrigation control have no acceptance criteria in this revision.

## 3. System Overview

A breadboard node first reports illuminance to a Linux workstation. Later, nodes at three raised beds and an unobstructed reference site send readings to a locally controlled backend. Comparisons depend on acquisition time, historical site assignments, validity and calibration provenance. The reference site tracks shared lighting conditions. Absolute calibration requires separate evidence.

## 4. Definitions and Acronyms

| Term | Meaning |
| --- | --- |
| Node / site | Physical sensing device / user-defined monitoring location. A node can move between sites. |
| Autonomous / production | Battery-capable unattended operation / configuration intended for operational release beyond experiments. |
| Valid / invalid | Usable reading / acquired reading rejected by a quality check. |
| Unavailable / saturated / missing | No reading obtained on an attempt / sensor response clipped at its limit / expected observation absent from the series. Zero can be valid. |
| Illuminance / exposure | Incident light weighted for human vision in lux (lx) / time integral in lux-hours (lx·h). |
| PAR / PPFD / DLI | Photosynthetically active radiation / photosynthetic photon flux density / daily light integral. Illuminance directly measures none of these or solar irradiance. |
| Accuracy / repeatability / variation | Agreement with a reference / spread under repeated stable conditions / differences among devices under common conditions. |
| UTC / day | Coordinated Universal Time / calendar day in the site's configured time zone. |
| I2C / USB / GPIO / ADC | Inter-integrated circuit bus / Universal Serial Bus / general-purpose input/output / analog-to-digital converter. |
| PCB / ERC / DRC / IP | Printed circuit board / electrical rules check / design rules check / ingress protection in enclosure ratings. |
| TBD / TBR | To be determined / to be resolved after review. |

## 5. Assumptions and Constraints

- The ESP32-C6, VEML7700 and Rust constraints apply to the initial prototype. The Seeed Studio XIAO ESP32-C6 is the preferred candidate. Production choices remain open.
- ESP-NOW, Thread, Wi-Fi and LoRa are under evaluation. No production protocol is mandated. Local operation can use a local network without Internet service.
- Concurrent monitoring means overlapping coverage. Time alignment requires a separate tolerance. Batching makes receipt time an unreliable substitute for acquisition time.
- A high-light operating range may conflict with sensor saturation. Flagging saturation does not recover clipped data. Optical losses and spectral variation can bias comparisons.
- Outdoor operation and charging can have different temperature limits. The energy budget must account for charging interruptions, shade and radio activity. Cost and autonomy feasibility remain open.

## 6. Requirements Conventions

Each record joins the statement, rationale and acceptance criterion in §§7–17 to the title, priority, phase, verification method and both statuses in §19 by persistent ID. IDs use GSN-CATEGORY-### with the category codes in §1. Never renumber or reuse IDs.

- **SHALL** denotes a mandatory obligation upon approval. **SHOULD** denotes a recommendation and **MAY** an option. Priority sets planning order only. P1 means essential, P2 important and P3 desirable.
- Phase denotes first planned application, with rechecks on affected revisions. Phase 9 provisionally groups production controls with custom hardware review. Apply production controls before any production deployment regardless of schedule.
- Requirement states are Proposed, Approved, Deferred and Retired. Verification states are Not Verified, Partially Verified, Verified, Failed and Not Applicable.
- Primary methods are I (inspection), A (analysis), D (demonstration) and T (test). A TBD in a criterion flags incomplete objective coverage. Resolve it before claiming the affected performance. Functional checks alone establish no accuracy or timing bound.
- Retain evidence against applicable revisions. Keep proposed changes separate from approved text. Targets and open decisions do not create obligations.

## 7. System-Level Requirements

| Requirement ID | Statement | Rationale | Acceptance criteria |
| --- | --- | --- | --- |
| GSN-SYS-001 | The system SHALL acquire environmental measurements at designated monitoring locations. | Establish site conditions. | A designated site produces a valid reading of the configured quantity. |
| GSN-SYS-002 | The system SHALL monitor physically separate locations concurrently. | Compare exposure under shared weather. | Separate sites produce readings over overlapping observation periods. |
| GSN-SYS-003 | The system SHALL support three garden locations and one reference location concurrently. | Cover the initial garden. | All four sites produce distinguishable streams during the same deployment. |
| GSN-SYS-004 | The system SHALL uniquely identify each deployed node. | Prevent source collisions. | Each deployed node maps to a distinct identifier in received data. |
| GSN-SYS-005 | The system SHALL associate each deployed node with a user-defined location. | Separate site identity from equipment. | A user assignment resolves to the selected site for each node. |
| GSN-SYS-006 | The system SHALL acquire and persist measurements locally without Internet access. | Avoid external dependencies. | Readings acquired while disconnected from the Internet are retrievable locally before reconnection. |
| GSN-SYS-007 | The system SHALL accept additional environmental sensor types through defined hardware and software interfaces. | Reuse the platform. | An added sensor type supplies data via both documented interfaces without changing existing sensor drivers. |
| GSN-SYS-008 | The system SHALL retrieve historical readings by location and time interval. | Support retrospective analysis. | A query returns all and only records matching both filters in a known dataset. |
| GSN-SYS-009 | The system SHALL allow designation of a node as a reference source. | Anchor site comparisons. | The selected node's readings are identifiable as reference data. |
| GSN-SYS-010 | The system SHALL support comparison of readings from different periods of the year at the same site. | Assess seasonal shading. | A comparison shows both selected periods for one site with dates and units. |

## 8. Sensor and Measurement Requirements

| Requirement ID | Statement | Rationale | Acceptance criteria |
| --- | --- | --- | --- |
| GSN-SEN-001 | The initial node SHALL measure ambient illuminance. | Characterize available light. | Under distinct steady, unsaturated light levels, valid readings follow the ordering of the levels. Absolute accuracy TBD. |
| GSN-SEN-002 | The system SHALL report illuminance in lux. | Ensure consistent interpretation. | Each illuminance output identifies lux or lx as its unit. |
| GSN-SEN-003 | The acquisition subsystem SHALL detect and report saturation in intense sunlight. | Prevent clipped readings from biasing exposure. | Confirmed saturation in sunlight is flagged and unsaturated controls remain unflagged. Exposure conditions TBD. |
| GSN-SEN-004 | The system SHALL allow configuration of the sampling interval. | Adapt cadence to the experiment. | Changing the configured interval changes the observed acquisition cadence. |
| GSN-SEN-005 | The bench prototype SHALL support a nominal 1 s sampling interval. | Enable interactive diagnostics. | The 1 s setting produces a 1 s cadence within timing tolerance TBD over duration TBD. |
| GSN-SEN-006 | The deployed node SHALL support a nominal 60 s sampling interval. | Provide a common operating profile. | At the 60 s setting, observed intervals meet tolerance TBD over duration TBD. |
| GSN-SEN-007 | The system SHALL distinguish valid, invalid, unavailable and saturated measurements. | Prevent misuse of faulty readings. | Each of the four input conditions produces a distinguishable corresponding state. |
| GSN-SEN-008 | The system SHALL expose raw readings with their applicable acquisition settings for characterization. | Enable independent reconstruction. | Captured raw values match sensor output and include the active settings affecting interpretation. |
| GSN-SEN-009 | The system SHALL support sensor-specific calibration coefficients. | Account for device variation. | Distinct coefficient sets produce the independently calculated corrections for their assigned sensors. |
| GSN-SEN-010 | The system SHALL identify the calibration configuration used for each corrected value. | Reproduce corrections. | Each corrected record resolves to the actual coefficients used, including after recalibration. |
| GSN-SEN-011 | The system SHALL calculate relative daily illuminance exposure between a site and its reference. | Compare shade across sites. | Results match independent calculations for aligned days. Metric, gap rules, zero-reference handling and tolerance TBD. |
| GSN-SEN-012 | The system SHALL estimate daily direct sunlight duration using a documented classifier. | Inform planting decisions. | Daily totals reproduce the documented classification and aggregation on labeled inputs. Method and tolerance TBD. |
| GSN-SEN-013 | The system SHALL identify estimated transitions between direct sunlight and shade within a day. | Locate shading windows. | Reported times and directions match independently derived transitions. Classifier and timing tolerance TBD. |
| GSN-SEN-014 | The system SHALL calculate daily integrated illuminance in lux-hours. | Summarize cumulative exposure. | Integration matches an independent local-day calculation in lx·h. Gap policy, integration rule and tolerance TBD. |
| GSN-SEN-015 | The system SHALL distinguish direct measurements from derived, estimated and modeled quantities. | Preserve scientific provenance. | Outputs identify the correct origin class for examples of each kind. |
| GSN-SEN-016 | The development platform SHALL concurrently sample digital illuminance and analog light sensors. | Compare sensor responses. | Both channels produce paired readings during the same run. Maximum pair skew TBD. |
| GSN-SEN-017 | The system SHALL align readings from different sites by acquisition time for comparison. | Avoid transport timing bias. | Pairs with known offsets are accepted or excluded according to alignment tolerance TBD. |

## 9. Hardware Requirements

| Requirement ID | Statement | Rationale | Acceptance criteria |
| --- | --- | --- | --- |
| GSN-HWR-001 | The initial prototype SHALL use an ESP32-C6 development board. | Constrain the first firmware target. | Board markings and vendor documentation confirm ESP32-C6. |
| GSN-HWR-002 | The initial prototype SHALL use a VEML7700 ambient light sensor module. | Establish a comparison baseline. | The installed module and its documentation identify the VEML7700. |
| GSN-HWR-003 | The initial prototype SHALL communicate with the illuminance sensor over I2C. | Enable digital acquisition. | The connected sensor acknowledges its address and returns readable measurement data. |
| GSN-HWR-004 | The development platform SHALL provide an analog input for experimental light circuits. | Enable comparative measurements. | Known in-range signals yield corresponding digitized readings. Input range and error limits TBD. |
| GSN-HWR-005 | The initial prototype SHALL operate from USB power. | Simplify bench setup. | The prototype starts and samples with USB as its only supply. |
| GSN-HWR-006 | The platform SHALL support programming and diagnostics through a wired development interface. | Enable repeatable development. | A firmware image is loaded and diagnostic output received over the wired interface. |
| GSN-HWR-007 | The hardware design SHALL document available sensor interfaces and GPIO resources. | Prevent expansion conflicts. | The interface map agrees with the pinout and identifies assigned, reserved and free resources. |
| GSN-HWR-008 | Connected components SHALL remain within specified electrical operating limits under defined conditions. | Avoid electrical damage and invalid operation. | Worst-case supply, signal and load calculations meet manufacturer operating limits for each connection. Operating envelope TBD per build. |
| GSN-HWR-009 | The project SHALL maintain revision-controlled schematics and component information for custom hardware. | Reconstruct design revisions. | Each custom revision resolves to its matching schematic and component records in version control. |
| GSN-HWR-010 | Each custom design SHALL include a bill of materials listing manufacturer, manufacturer part number, quantity and reference designators for fitted components. | Enable procurement and assembly. | Each fitted reference appears once and grouped quantities match the design. |

## 10. Firmware Requirements

| Requirement ID | Statement | Rationale | Acceptance criteria |
| --- | --- | --- | --- |
| GSN-FWR-001 | The initial application firmware SHALL be implemented in Rust. | Establish the embedded toolchain. | Rust application sources build successfully for the documented board target. |
| GSN-FWR-002 | Firmware SHALL initialize configured environmental sensors at startup. | Ensure known acquisition settings. | Present sensors enter the configured acquisition state after startup. |
| GSN-FWR-003 | Firmware SHALL detect an unavailable initial illuminance sensor during initialization. | Expose wiring or device faults. | Startup reports absence when disconnected and detects the connected VEML7700 over I2C. |
| GSN-FWR-004 | Firmware SHALL acquire readings at the configured sampling interval. | Preserve the intended time base. | Acquisition timestamps follow each tested setting within jitter and drift limits TBD. |
| GSN-FWR-005 | The prototype SHALL transmit measurement information over USB serial. | Enable Linux bench capture. | A Linux workstation captures readable measurements and status over USB serial. |
| GSN-FWR-006 | Firmware SHALL report acquisition failures as errors rather than valid readings. | Prevent false observations. | An induced read failure produces an explicit error and no valid value for that attempt. |
| GSN-FWR-007 | Firmware SHALL resume acquisition after temporary sensor communication failures without manual power cycling. | Reduce operator intervention. | Fresh valid readings resume after communication returns without a power cycle. Recovery deadline TBD. |
| GSN-FWR-008 | Firmware SHALL expose its version through a diagnostic interface. | Trace deployed behavior. | The reported identifier matches the installed build. |
| GSN-FWR-009 | Firmware SHALL define configurable acquisition parameters independently of sensor driver code. | Simplify experiments. | Changing acquisition settings requires no driver edits. |
| GSN-FWR-010 | Firmware SHALL separate acquisition logic from transport implementations. | Allow alternative delivery paths. | Acquisition can run with a substitute output interface without transport-specific changes to acquisition code. |
| GSN-FWR-011 | Firmware SHALL flag saturated illuminance readings and exclude them from ordinary valid output. | Protect downstream calculations. | A known saturation input produces a saturation indication and no ordinary valid sample. |

## 11. Communication Requirements

| Requirement ID | Statement | Rationale | Acceptance criteria |
| --- | --- | --- | --- |
| GSN-COM-001 | The distributed system SHALL transmit environmental measurements wirelessly. | Avoid garden data cabling. | A receiver recovers the originating node's readings over a wireless link. |
| GSN-COM-002 | Each transmitted measurement message SHALL identify its originating node. | Preserve attribution. | Messages from distinct senders resolve to the correct nodes. |
| GSN-COM-003 | The communication format SHALL include a schema version identifier. | Enable format evolution. | Each defined measurement message includes a readable identifier resolving to its schema. |
| GSN-COM-004 | The system SHALL allow transmission cadence to be configured independently of sampling cadence. | Manage radio activity. | Changing transmission cadence changes send times while sampling stays fixed within timing tolerances TBD. |
| GSN-COM-005 | The system SHALL transmit multiple measurements in a single communication session. | Amortize communication overhead. | The receiver recovers multiple distinct samples from one session. |
| GSN-COM-006 | The system SHALL expose information identifying missing measurement messages. | Quantify delivery gaps. | Deliberately omitted messages in a known stream can be identified. Reordering window TBD. |
| GSN-COM-007 | The receiver SHALL detect duplicate measurement messages. | Avoid double counting. | Replayed messages are recognized while distinct equal-valued readings remain distinguishable. Detection window TBD. |
| GSN-COM-008 | The initial wireless deployment SHALL operate without external cloud services. | Preserve local control. | The local receiver obtains measurements with external services disconnected. |
| GSN-COM-009 | The architecture SHALL define interfaces for alternative wireless transports. | Allow comparative evaluation. | The documented interface permits a substitute transport without changes to acquisition logic. |

## 12. Data Management Requirements

| Requirement ID | Statement | Rationale | Acceptance criteria |
| --- | --- | --- | --- |
| GSN-DAT-001 | The system SHALL persist received environmental measurements in a locally controlled store. | Retain observations independently. | Received records remain retrievable locally after a store restart. |
| GSN-DAT-002 | Each stored measurement SHALL carry its acquisition timestamp or an explicitly labeled estimate of that time. | Preserve timing across delays. | Delayed records retain acquisition times and estimated times carry an estimate indicator. |
| GSN-DAT-003 | The backend SHALL represent persisted measurement timestamps in UTC. | Avoid local clock ambiguity. | Records with different input offsets resolve to the correct UTC instants. |
| GSN-DAT-004 | Stored measurements SHALL identify source node, measurement type, value, unit and validity state. | Enable consistent interpretation. | Each record contains the listed fields with explicit absence for unavailable values. |
| GSN-DAT-005 | The system SHALL preserve historical node-to-location assignments across relocations. | Avoid rewriting site history. | Records before and after relocation resolve to their respective acquisition sites. |
| GSN-DAT-006 | The system SHALL export historical measurements in a documented machine-readable format. | Enable independent analysis. | An independent reader using the format description reconstructs selected records and metadata. |
| GSN-DAT-007 | The system SHALL visualize measurements over a user-selected time interval. | Expose temporal patterns. | Displayed points match the selected interval and stored values. |
| GSN-DAT-008 | The system SHALL distinguish missing measurements from measured zeros. | Avoid false darkness. | An omitted sample appears as a gap and a valid zero remains numeric zero. |
| GSN-DAT-009 | The system SHALL group daily analysis by the configured site time zone. | Match garden calendar days. | UTC observations map to expected local dates across midnight and daylight-saving changes where applicable. |

## 13. Power Management Requirements

| Requirement ID | Statement | Rationale | Acceptance criteria |
| --- | --- | --- | --- |
| GSN-PWR-001 | The autonomous node SHALL operate from a rechargeable battery. | Enable untethered monitoring. | Battery power alone supports startup, acquisition and transmission. |
| GSN-PWR-002 | The autonomous node SHALL support a reduced-power state between scheduled activities. | Extend endurance. | Measured mean input power between activities is lower than during acquisition at the same supply voltage and scheduled operation resumes. |
| GSN-PWR-003 | The solar node SHALL replenish battery energy from a photovoltaic source. | Sustain unattended operation. | Net stored energy increases under defined illumination, load and initial charge conditions TBD. |
| GSN-PWR-004 | The autonomous node SHALL report battery voltage. | Track energy supply health. | Reported voltage agrees with a reference meter over the battery range within error TBD. |
| GSN-PWR-005 | The battery subsystem SHALL enforce the selected cell manufacturer's protection limits for the chosen chemistry. | Limit battery hazards. | Documented protection thresholds including tolerances meet each applicable manufacturer limit. Cell and limits TBD. |
| GSN-PWR-006 | The charger SHALL inhibit charging outside the battery manufacturer's allowable charging temperature range. | Prevent out-of-range charging. | Charging is inhibited below and above the specified range. Temperature limits and inhibit-current criterion TBD. |
| GSN-PWR-007 | The project SHALL characterize energy use during startup, acquisition, communication and low-power operation. | Locate energy costs. | Measured voltage and current traces yield energy for each named state with durations and uncertainty. |
| GSN-PWR-008 | The solar design SHALL include an energy budget using measured consumption and defined harvesting conditions. | Assess seasonal feasibility. | The budget reconciles measured loads, harvest assumptions, losses and resulting surplus or deficit over a stated period. |
| GSN-PWR-009 | The solar design SHALL permit placing the panel independently of the light sensor where installation requires it. | Measure shade while harvesting light. | The panel supplies power from a separate position without moving the sensor. Required separation TBD. |

## 14. Environmental and Mechanical Requirements

| Requirement ID | Statement | Rationale | Acceptance criteria |
| --- | --- | --- | --- |
| GSN-ENV-001 | The field node SHALL operate outdoors within documented environmental limits. | Support field observations. | The node acquires and reports data throughout the specified exposure profile. Limits and duration TBD. |
| GSN-ENV-002 | The enclosure SHALL protect electronics against precipitation, irrigation spray and dust under defined conditions. | Reduce ingress failures. | Each exposure meets ingress and post-exposure function criteria. Profiles and permissible ingress TBD. |
| GSN-ENV-003 | The mount SHALL allow upward-facing horizontal installation of the sensing surface. | Standardize exposure geometry. | A level confirms horizontal orientation with the sensing face up. Angular tolerance TBD. |
| GSN-ENV-004 | The mount SHALL permit sensor height adjustment relative to vegetation. | Accommodate growth. | The sensor can be secured at different heights over the required range TBD. |
| GSN-ENV-005 | The field node SHALL permit relocation without replacing electronics. | Reuse field equipment. | The same electronics acquire readings at the new site after relocation. |
| GSN-ENV-006 | The mechanical design SHALL prevent the panel, enclosure and mount from shading the sensor within its measurement field of view. | Avoid systematic shading bias. | Geometry analysis shows no obstruction across the defined viewing angles and supported configurations TBD. |
| GSN-ENV-007 | The project SHALL characterize illuminance changes caused by protective windows and diffusers. | Quantify optical bias. | Paired readings with and without each fitted optical element quantify changes versus incidence angle and light level with uncertainty. |
| GSN-ENV-008 | The enclosure SHALL allow access to serviceable parts using documented maintenance procedures. | Enable field maintenance. | Each listed serviceable part is accessible and the enclosure can be reassembled using the documented steps. |

## 15. Reliability and Maintainability Requirements

| Requirement ID | Statement | Rationale | Acceptance criteria |
| --- | --- | --- | --- |
| GSN-REL-001 | The node SHALL automatically resume scheduled operation when supply power returns within specified startup limits. | Recover unattended after power loss. | Acquisition and configured reporting resume without intervention after restoration. Startup limits and deadline TBD. |
| GSN-REL-002 | The wireless node SHALL resume transmission when network availability returns. | Limit outage impact. | The receiver obtains fresh measurements after link restoration. Recovery time TBD. |
| GSN-REL-003 | The autonomous node SHALL store measurements locally during communication outages. | Preserve observations during interruptions. | Readings acquired during an outage remain retrievable locally for the defined capacity and duration TBD. |
| GSN-REL-004 | The system SHALL expose diagnostics distinguishing node unavailability from sensor acquisition failures. | Localize faults. | A silent node and a reporting node with a failed sensor produce distinct diagnoses. Silence timeout TBD. |
| GSN-REL-005 | An individual node failure SHALL leave independent nodes able to acquire measurements. | Contain failures. | Other independent nodes continue sampling when one node stops operating. |
| GSN-REL-006 | The system SHALL associate deployed node identifiers with hardware and firmware revisions. | Reconstruct deployed configurations. | Each deployed identifier resolves to the installed hardware and firmware revisions. |

## 16. Security Requirements

| Requirement ID | Statement | Rationale | Acceptance criteria |
| --- | --- | --- | --- |
| GSN-SEC-001 | The project SHALL exclude operational credentials and private authentication material from version control. | Prevent disclosure. | Review of tracked content and repository history finds no operational credentials or private authentication material. |
| GSN-SEC-002 | The production wireless system SHALL authenticate participating nodes. | Exclude unrecognized sources. | Enrolled nodes authenticate and unauthenticated submissions are rejected. |
| GSN-SEC-003 | The production wireless system SHALL detect unauthorized changes to transmitted measurements. | Protect measurement integrity. | Modified messages fail integrity checks while intact authenticated controls pass. |
| GSN-SEC-004 | The production system SHALL restrict configuration changes to authorized users or services. | Prevent unauthorized reconfiguration. | Authorized changes succeed and unauthorized attempts leave configuration unchanged. Authorization policy TBD. |

## 17. Verification and Validation Requirements

| Requirement ID | Statement | Rationale | Acceptance criteria |
| --- | --- | --- | --- |
| GSN-VER-001 | The project SHALL link each approved requirement to its verification activities. | Identify coverage gaps. | Every approved ID resolves to planned or executed verification records and each record references its applicable IDs. |
| GSN-VER-002 | Verification activities SHALL produce documented evidence supporting their outcomes. | Enable independent review. | Records include objective, preconditions, equipment, procedure, expected result, criteria, actual result, disposition and supporting observations. |
| GSN-VER-003 | Hardware verification records SHALL identify the applicable hardware revision. | Bind evidence to physical configuration. | Each record identifies the evaluated board revision or uniquely documented prototype configuration. |
| GSN-VER-004 | Software verification records SHALL identify the applicable software or firmware revision. | Reproduce evaluated behavior. | Each record resolves to the evaluated build or source revision. |
| GSN-VER-005 | The project SHALL characterize repeatability, measurement range, saturation and inter-device variation. | Establish usable measurement limits. | A report quantifies all four properties with conditions, methods and uncertainty. Reference and statistical definitions TBD. |
| GSN-VER-006 | Each applicable schematic revision SHALL undergo electrical rules checking before release. | Detect connectivity faults. | A pre-release ERC report matches the schematic revision and records disposition of remaining findings. |
| GSN-VER-007 | Each applicable PCB revision SHALL undergo design rules checking before manufacturing release. | Detect layout violations. | A pre-release DRC report matches the PCB revision and records disposition of remaining findings. |
| GSN-VER-008 | The project SHALL validate sunlight classification against independent field observations of sun and shade. | Assess real-world classification performance. | Time-matched observations and predictions yield documented errors for both classes. Observation protocol and acceptance threshold TBD. |

## 18. Preliminary Engineering Targets

These provisional objectives guide feasibility studies. None is an approved requirement or verified capability. The 60 s and four-node objectives also appear in proposed functional requirements. Their inclusion here changes no acceptance criterion. USD is the assumed currency, TBR.

| Target ID | Description | Target value | Units | Related requirements | Validation approach | Outstanding assumptions |
| --- | --- | --- | --- | --- | --- | --- |
| ET-01 | Illuminance range | 100–130,000 | lx | GSN-SEN-001, GSN-SEN-003, GSN-VER-005 | Sweep a controlled source against a calibrated lux meter. | Lab range, geometry, saturation and allowed error TBD. |
| ET-02 | Calibrated inter-node variation | ≤ 5 | % | GSN-SEN-009, GSN-VER-005 | Compare colocated calibrated units under common illumination. | Statistic, population, reference and test levels TBD. |
| ET-03 | Stable-condition repeatability | ≤ 2 | % | GSN-VER-005 | Repeat readings under monitored steady illumination. | Stability, statistic, duration and sample count TBD. |
| ET-04 | Direct sunlight classification accuracy | ≥ 95 | % | GSN-SEN-012, GSN-VER-008 | Compare predictions with independent field labels. | Class balance, scoring unit and weather coverage TBD. |
| ET-05 | Nominal sampling interval | 60 | s | GSN-SEN-006, GSN-FWR-004 | Compare acquisition timestamps with a reference clock. | Jitter and observation period TBD. |
| ET-06 | Nominal wireless transmission interval | 5 | min | GSN-COM-004, GSN-COM-005 | Time sessions at the receiver. | Batching, retries and clock tolerance TBD. |
| ET-07 | Offline buffering | 24 | h | GSN-REL-003 | Compare retained records with an outage log. | Sample size, cadence and capacity feasibility TBD. |
| ET-08 | Autonomous average current | < 1 | mA | GSN-PWR-002, GSN-PWR-007 | Integrate battery current with a power analyzer over complete cycles. | Battery voltage, duty cycle and radio conditions TBD. |
| ET-09 | Solar autonomy without meaningful input | ≥ 14 | days | GSN-PWR-001, GSN-PWR-008 | Log battery-only endurance under representative load. | Usable capacity, initial charge, temperature and negligible input cutoff TBD. |
| ET-10 | Outdoor operating temperature | −5 to 60 | °C | GSN-ENV-001, GSN-PWR-006 | Exercise acquisition in an environmental chamber. | Dwell, humidity and operating modes TBD. Charging limits are separate. |
| ET-11 | Enclosure protection | IP65 | IP code | GSN-ENV-002 | Evaluate the assembled enclosure using dust and water-jet test equipment. | Test configuration and qualification evidence TBD. No certification claimed. |
| ET-12 | Initial deployment | 4 | nodes | GSN-SYS-003, GSN-SYS-009 | Observe concurrent garden and reference streams. | Three beds and one unshaded reference site available. |
| ET-13 | Long-term scale | ≥ 50 | nodes | GSN-SYS-002, GSN-COM-006, GSN-DAT-001 | Assess radio and ingestion capacity under representative traffic. | Topology, load, delivery goals and feasibility TBD. |
| ET-14 | Production light-sensing circuitry cost | < 3 | USD/node | GSN-HWR-010, GSN-SEN-001 | Cost the sensing circuit using supplier quotations. | Volume, included parts and feasibility TBD. |
| ET-15 | Complete node cost | < 15 | USD/node | GSN-HWR-010, GSN-PWR-003, GSN-ENV-002 | Estimate complete production cost from quotes and assembly inputs. | Exclude optional long-range radio. Volume, cost basis and feasibility TBD. |

## 19. Requirements Traceability Matrix

Each row completes the corresponding record in §§7–17. Test case IDs remain TBD pending detailed verification planning.

| Requirement ID | Short title | Priority | Applicable development phase | Verification method | Test case ID | Requirement status | Verification status |
| --- | --- | --- | --- | --- | --- | --- | --- |
| GSN-SYS-001 | Environmental Monitoring | P1 | 1 | T | TBD | Proposed | Not Verified |
| GSN-SYS-002 | Distributed Monitoring | P1 | 3 | T | TBD | Proposed | Not Verified |
| GSN-SYS-003 | Initial Deployment | P1 | 8 | D | TBD | Proposed | Not Verified |
| GSN-SYS-004 | Node Identification | P1 | 3 | T | TBD | Proposed | Not Verified |
| GSN-SYS-005 | Location Association | P2 | 3 | D | TBD | Proposed | Not Verified |
| GSN-SYS-006 | Local Operation | P1 | 4 | T | TBD | Proposed | Not Verified |
| GSN-SYS-007 | Modular Expansion | P2 | 10 | D | TBD | Proposed | Not Verified |
| GSN-SYS-008 | Historical Analysis | P1 | 4 | T | TBD | Proposed | Not Verified |
| GSN-SYS-009 | Reference Monitoring | P2 | 3 | D | TBD | Proposed | Not Verified |
| GSN-SYS-010 | Seasonal Comparison | P2 | 8 | D | TBD | Proposed | Not Verified |
| GSN-SEN-001 | Illuminance Measurement | P1 | 1 | T | TBD | Proposed | Not Verified |
| GSN-SEN-002 | Illuminance Units | P1 | 1 | I | TBD | Proposed | Not Verified |
| GSN-SEN-003 | Direct Sunlight Operation | P1 | 8 | T | TBD | Proposed | Not Verified |
| GSN-SEN-004 | Configurable Sampling | P2 | 1 | D | TBD | Proposed | Not Verified |
| GSN-SEN-005 | Development Sampling | P1 | 1 | T | TBD | Proposed | Not Verified |
| GSN-SEN-006 | Operational Sampling | P1 | 6 | T | TBD | Proposed | Not Verified |
| GSN-SEN-007 | Measurement Validity | P1 | 1 | T | TBD | Proposed | Not Verified |
| GSN-SEN-008 | Raw Measurement Retention | P2 | 2 | I | TBD | Proposed | Not Verified |
| GSN-SEN-009 | Individual Calibration | P2 | 2 | T | TBD | Proposed | Not Verified |
| GSN-SEN-010 | Calibration Traceability | P2 | 2 | I | TBD | Proposed | Not Verified |
| GSN-SEN-011 | Relative Exposure | P2 | 8 | A | TBD | Proposed | Not Verified |
| GSN-SEN-012 | Sunlight Duration | P1 | 8 | A | TBD | Proposed | Not Verified |
| GSN-SEN-013 | Sunlight Timing | P2 | 8 | A | TBD | Proposed | Not Verified |
| GSN-SEN-014 | Integrated Illuminance | P2 | 4 | A | TBD | Proposed | Not Verified |
| GSN-SEN-015 | Measurement Classification | P1 | 4 | I | TBD | Proposed | Not Verified |
| GSN-SEN-016 | Sensor Comparison | P1 | 2 | T | TBD | Proposed | Not Verified |
| GSN-SEN-017 | Measurement Alignment | P1 | 3 | T | TBD | Proposed | Not Verified |
| GSN-HWR-001 | Initial Microcontroller | P1 | 1 | I | TBD | Proposed | Not Verified |
| GSN-HWR-002 | Initial Illuminance Sensor | P1 | 1 | I | TBD | Proposed | Not Verified |
| GSN-HWR-003 | Digital Sensor Interface | P1 | 1 | T | TBD | Proposed | Not Verified |
| GSN-HWR-004 | Analog Sensor Interface | P1 | 2 | T | TBD | Proposed | Not Verified |
| GSN-HWR-005 | USB Power | P1 | 1 | D | TBD | Proposed | Not Verified |
| GSN-HWR-006 | Development Interface | P1 | 1 | D | TBD | Proposed | Not Verified |
| GSN-HWR-007 | Sensor Expansion | P3 | 5 | I | TBD | Proposed | Not Verified |
| GSN-HWR-008 | Electrical Compatibility | P1 | 1 | A | TBD | Proposed | Not Verified |
| GSN-HWR-009 | Hardware Documentation | P1 | 9 | I | TBD | Proposed | Not Verified |
| GSN-HWR-010 | Component Identification | P1 | 9 | I | TBD | Proposed | Not Verified |
| GSN-FWR-001 | Firmware Implementation | P1 | 1 | D | TBD | Proposed | Not Verified |
| GSN-FWR-002 | Sensor Initialization | P1 | 1 | T | TBD | Proposed | Not Verified |
| GSN-FWR-003 | Sensor Detection | P1 | 1 | T | TBD | Proposed | Not Verified |
| GSN-FWR-004 | Sensor Acquisition | P1 | 1 | T | TBD | Proposed | Not Verified |
| GSN-FWR-005 | Serial Diagnostics | P1 | 1 | D | TBD | Proposed | Not Verified |
| GSN-FWR-006 | Acquisition Error Handling | P1 | 1 | T | TBD | Proposed | Not Verified |
| GSN-FWR-007 | Sensor Recovery | P2 | 2 | T | TBD | Proposed | Not Verified |
| GSN-FWR-008 | Firmware Identification | P2 | 3 | I | TBD | Proposed | Not Verified |
| GSN-FWR-009 | Configuration Management | P2 | 2 | I | TBD | Proposed | Not Verified |
| GSN-FWR-010 | Transport Independence | P2 | 3 | I | TBD | Proposed | Not Verified |
| GSN-FWR-011 | Saturation Handling | P1 | 1 | T | TBD | Proposed | Not Verified |
| GSN-COM-001 | Wireless Communication | P1 | 3 | D | TBD | Proposed | Not Verified |
| GSN-COM-002 | Message Identification | P1 | 3 | T | TBD | Proposed | Not Verified |
| GSN-COM-003 | Message Versioning | P2 | 3 | I | TBD | Proposed | Not Verified |
| GSN-COM-004 | Transmission Interval | P2 | 3 | T | TBD | Proposed | Not Verified |
| GSN-COM-005 | Batched Transmission | P2 | 3 | T | TBD | Proposed | Not Verified |
| GSN-COM-006 | Delivery Monitoring | P1 | 3 | T | TBD | Proposed | Not Verified |
| GSN-COM-007 | Duplicate Detection | P2 | 3 | T | TBD | Proposed | Not Verified |
| GSN-COM-008 | Local Network Operation | P1 | 3 | D | TBD | Proposed | Not Verified |
| GSN-COM-009 | Transport Extensibility | P3 | 3 | I | TBD | Proposed | Not Verified |
| GSN-DAT-001 | Measurement Storage | P1 | 4 | T | TBD | Proposed | Not Verified |
| GSN-DAT-002 | Measurement Timestamp | P1 | 4 | T | TBD | Proposed | Not Verified |
| GSN-DAT-003 | Time Standard | P1 | 4 | I | TBD | Proposed | Not Verified |
| GSN-DAT-004 | Measurement Metadata | P1 | 4 | I | TBD | Proposed | Not Verified |
| GSN-DAT-005 | Configuration History | P2 | 4 | T | TBD | Proposed | Not Verified |
| GSN-DAT-006 | Data Export | P2 | 4 | D | TBD | Proposed | Not Verified |
| GSN-DAT-007 | Data Visualization | P2 | 4 | D | TBD | Proposed | Not Verified |
| GSN-DAT-008 | Missing Data | P1 | 4 | T | TBD | Proposed | Not Verified |
| GSN-DAT-009 | Local Time Analysis | P1 | 4 | T | TBD | Proposed | Not Verified |
| GSN-PWR-001 | Battery Operation | P1 | 6 | D | TBD | Proposed | Not Verified |
| GSN-PWR-002 | Low-Power Operation | P1 | 6 | T | TBD | Proposed | Not Verified |
| GSN-PWR-003 | Solar Charging | P1 | 7 | T | TBD | Proposed | Not Verified |
| GSN-PWR-004 | Battery Monitoring | P2 | 6 | T | TBD | Proposed | Not Verified |
| GSN-PWR-005 | Battery Protection | P1 | 6 | A | TBD | Proposed | Not Verified |
| GSN-PWR-006 | Charging Temperature | P1 | 7 | T | TBD | Proposed | Not Verified |
| GSN-PWR-007 | Power Characterization | P1 | 6 | A | TBD | Proposed | Not Verified |
| GSN-PWR-008 | Solar Energy Budget | P1 | 7 | A | TBD | Proposed | Not Verified |
| GSN-PWR-009 | Independent Panel Placement | P3 | 7 | D | TBD | Proposed | Not Verified |
| GSN-ENV-001 | Outdoor Deployment | P1 | 8 | T | TBD | Proposed | Not Verified |
| GSN-ENV-002 | Environmental Protection | P1 | 8 | T | TBD | Proposed | Not Verified |
| GSN-ENV-003 | Sensor Orientation | P1 | 8 | D | TBD | Proposed | Not Verified |
| GSN-ENV-004 | Adjustable Height | P2 | 8 | D | TBD | Proposed | Not Verified |
| GSN-ENV-005 | Relocation | P2 | 8 | D | TBD | Proposed | Not Verified |
| GSN-ENV-006 | Optical Interference | P1 | 8 | A | TBD | Proposed | Not Verified |
| GSN-ENV-007 | Optical Characterization | P1 | 8 | A | TBD | Proposed | Not Verified |
| GSN-ENV-008 | Serviceability | P2 | 8 | D | TBD | Proposed | Not Verified |
| GSN-REL-001 | Power Recovery | P1 | 6 | T | TBD | Proposed | Not Verified |
| GSN-REL-002 | Communication Recovery | P1 | 3 | T | TBD | Proposed | Not Verified |
| GSN-REL-003 | Offline Buffering | P2 | 6 | T | TBD | Proposed | Not Verified |
| GSN-REL-004 | Health Monitoring | P2 | 4 | T | TBD | Proposed | Not Verified |
| GSN-REL-005 | Fault Isolation | P1 | 3 | T | TBD | Proposed | Not Verified |
| GSN-REL-006 | Configuration Traceability | P2 | 3 | I | TBD | Proposed | Not Verified |
| GSN-SEC-001 | Credential Management | P1 | 0 | I | TBD | Proposed | Not Verified |
| GSN-SEC-002 | Node Authentication | P1 | 9 | T | TBD | Proposed | Not Verified |
| GSN-SEC-003 | Communication Integrity | P1 | 9 | T | TBD | Proposed | Not Verified |
| GSN-SEC-004 | Administrative Access | P1 | 9 | T | TBD | Proposed | Not Verified |
| GSN-VER-001 | Requirements Traceability | P1 | 0 | I | TBD | Proposed | Not Verified |
| GSN-VER-002 | Verification Evidence | P1 | 0 | I | TBD | Proposed | Not Verified |
| GSN-VER-003 | Hardware Revision Identification | P1 | 1 | I | TBD | Proposed | Not Verified |
| GSN-VER-004 | Software Revision Identification | P1 | 1 | I | TBD | Proposed | Not Verified |
| GSN-VER-005 | Sensor Characterization | P1 | 2 | A | TBD | Proposed | Not Verified |
| GSN-VER-006 | Electrical Verification | P1 | 9 | I | TBD | Proposed | Not Verified |
| GSN-VER-007 | PCB Verification | P1 | 9 | I | TBD | Proposed | Not Verified |
| GSN-VER-008 | Field Validation | P1 | 8 | A | TBD | Proposed | Not Verified |

## 20. Open Engineering Decisions

All entries await resolution. Record decisions and their rationale before revising affected requirements.

| Issue ID | Description | Affected requirements | Resolution status |
| --- | --- | --- | --- |
| OD-01 | Select final light sensor technology from comparative evidence. | GSN-SEN-001, GSN-SEN-016, GSN-VER-005 | Open |
| OD-02 | Define absolute illuminance error limits versus light level. | GSN-SEN-001, GSN-VER-005 | Open |
| OD-03 | Select calibration instruments and uncertainty budget. | GSN-SEN-009, GSN-VER-005 | Open |
| OD-04 | Define sunlight classification, transition rules and field scoring. | GSN-SEN-012, GSN-SEN-013, GSN-VER-008 | Open |
| OD-05 | Set cross-site synchronization and sample pairing tolerances. | GSN-SEN-016, GSN-SEN-017, GSN-DAT-002 | Open |
| OD-06 | Select diffuser and enclosure window geometry and materials. | GSN-ENV-006, GSN-ENV-007 | Open |
| OD-07 | Determine whether sensor temperature compensation is needed. | GSN-SEN-009, GSN-VER-005 | Open |
| OD-08 | Select analog signal conditioning and input range. | GSN-HWR-004, GSN-SEN-016 | Open |
| OD-09 | Define ADC resolution and accuracy for the analog path. | GSN-HWR-004, GSN-SEN-016 | Open |
| OD-10 | Select production wireless protocol and security provisions. | GSN-COM-001, GSN-COM-009, GSN-SEC-002, GSN-SEC-003 | Open |
| OD-11 | Determine border router architecture if Thread is selected. | GSN-COM-001, GSN-COM-008 | Open |
| OD-12 | Assess optional LoRa integration and gateway needs. | GSN-COM-001, GSN-COM-009 | Open |
| OD-13 | Define packet delivery objectives and loss accounting windows. | GSN-COM-006, GSN-COM-007, GSN-REL-002 | Open |
| OD-14 | Select battery chemistry and protection limits. | GSN-PWR-001, GSN-PWR-005, GSN-PWR-006 | Open |
| OD-15 | Size the solar panel for seasonal harvest and shading. | GSN-PWR-003, GSN-PWR-008, GSN-PWR-009 | Open |
| OD-16 | Select battery capacity for the measured duty cycle. | GSN-PWR-001, GSN-PWR-008 | Open |
| OD-17 | Select charge controller and temperature sensing strategy. | GSN-PWR-003, GSN-PWR-005, GSN-PWR-006 | Open |
| OD-18 | Determine hardware watchdog coverage and recovery strategy. | GSN-FWR-007, GSN-REL-001 | Open |
| OD-19 | Select offline storage technology and overflow policy. | GSN-REL-003, GSN-PWR-007 | Open |
| OD-20 | Select backend database and indexing strategy. | GSN-DAT-001, GSN-SYS-008 | Open |
| OD-21 | Define data retention policy for measurements and metadata. | GSN-DAT-001, GSN-DAT-005, GSN-SYS-008 | Open |
| OD-22 | Define firmware update, authorization and recovery strategy. | GSN-FWR-008, GSN-REL-006, GSN-SEC-004 | Open |
| OD-23 | Define outdoor operating and ingress test conditions. | GSN-ENV-001, GSN-ENV-002 | Open |
| OD-24 | Assess production cost targets, sourcing volume and included costs. | GSN-HWR-010, GSN-SYS-007 | Open |
| OD-25 | Define mounting height, orientation tolerances and panel separation. | GSN-ENV-003, GSN-ENV-004, GSN-ENV-006, GSN-PWR-009 | Open |
