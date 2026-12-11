# Direct-Mapped Cache Controller — RTL to GDSII Using Cadence EDA Tools

A **2 KB direct-mapped cache controller** designed in SystemVerilog and implemented through the Cadence digital design flow. The project progresses from RTL functional simulation in **Cadence Incisive**, to logic synthesis in **Cadence Genus**, and then to physical implementation in **Cadence Innovus**, through final GDSII stream-out.

The design uses 128 cache lines, four 32-bit words per line, a write-through policy, and no-write-allocate behavior on write misses.

## Project Specifications

| Parameter | Specification |
|---|---|
| Design | Direct-Mapped Cache Controller |
| RTL language | SystemVerilog |
| Cache capacity | 2 KB |
| Cache organization | Direct-mapped |
| Number of cache lines | 128 |
| Cache line size | 16 bytes |
| Words per line | 4 |
| Data word width | 32 bits |
| Address width | 16 bits |
| Main memory model | 64 KB |
| Write policy | Write-through |
| Write-miss policy | No-write-allocate |
| RTL simulation | Cadence Incisive |
| Waveform inspection | Cadence SimVision |
| Logic synthesis | Cadence Genus |
| Physical design | Cadence Innovus |
| Layout output | GDSII |

## Design Flow at a Glance

```text
SystemVerilog RTL + Testbench
            |
            v
Cadence Incisive — RTL Simulation
            |
            v
Cadence SimVision — Waveform Inspection
            |
            v
cache.tcl  ->  Cadence Genus — Logic Synthesis
            |
            v
Gate-Level Netlist + SDC + Synthesis Reports
            |
            v
Cadence Innovus — Physical Implementation
            |
            v
Floorplanning -> Placement -> Clock-Tree Synthesis
            |
            v
Routing -> Post-Route Optimization -> Timing Analysis
            |
            v
GDSII Stream-Out
```

## 1. RTL Functional Simulation — Cadence Incisive

### Inputs

- `cache_controller.sv` — SystemVerilog RTL for the cache controller.
- `cache_controller_tb.sv` — Testbench that drives requests and checks the controller's behavior, using the configured memory model.

The RTL and testbench are compiled and simulated with Cadence Incisive. The simulation exercises cache operations and memory transactions. The resulting waveform is inspected in Cadence SimVision.

### Behaviors inspected

- Reset and request/ready handshaking
- Cache read hits and read misses
- Four-word cache-line refill
- Memory read and write requests
- Write-through behavior
- Transaction and error counters

### Simulation evidence

![Cadence Incisive and SimVision RTL simulation waveform](images/incisive_output.png)

*Figure 1. Incisive/SimVision waveform showing cache-controller, memory-model, and testbench signals.*

Typical generated artifacts include `irun.log`, `irun.history`, `INCA_libs/`, and a waveform database such as `waves.shm/` or a VCD file, depending on the simulation setup.

## 2. Logic Synthesis — Cadence Genus

### Inputs

- `cache_controller.sv` — RTL source used for synthesis.
- `cache.tcl` — Tcl script that configures and runs the Genus synthesis flow.

### Invocation

Run the synthesis script from the directory containing `cache.tcl`:

```bash
genus -f cache.tcl
```

The script configures the design and constraints, then runs synthesis and technology mapping using the configured standard-cell libraries.

### Synthesis outputs

The flow generates the technology-mapped gate-level netlist and synthesis artifacts. In this project directory, relevant files include:

- `genus.log` — synthesis execution log
- `cache_controller_netlist.sv` — netlist artifact
- `cache_controller_final_netlist.sv` — final/optimized netlist artifact
- `cache_controller.sdc` and/or `cache_controller_output.sdc` — timing-constraint artifacts
- `cache_controller_area.repo` — area-related report artifact
- `cache_controller_timing.repo` — timing-related report artifact
- `cache_controller_power.repo` — power-related report artifact

The exact netlist and SDC passed to Innovus are the ones specified by the synthesis script and confirmed in the logs.

### Synthesis evidence

![Cadence Genus synthesized cache controller](images/genus_output.png)

*Figure 2. Cadence Genus design view of the synthesized cache controller and its standard-cell implementation.*

## 3. Physical Design — Cadence Innovus

### Inputs

The physical-design stage uses the synthesized gate-level netlist and the implementation data required by the configured technology environment, including:

- The final synthesized gate-level netlist
- The applicable SDC timing constraints
- Foundry/PDK technology files
- Standard-cell timing libraries and physical abstracts
- Physical-design and implementation settings

### Invocation

Launch the Innovus graphical interface:

```bash
innovus -gui
```

Load the synthesized netlist, timing constraints, and required technology/library files into Innovus.

### Physical implementation stages

1. **Design initialization** — Load and initialize the synthesized design and implementation setup.
2. **Floorplanning** — Define the core/die area and placement regions.
3. **Power planning** — Configure the power-distribution network as required by the technology setup.
4. **Placement** — Place standard cells within the floorplan.
5. **Clock-tree synthesis (CTS)** — Build the clock distribution network.
6. **Routing** — Route signal interconnects using the configured routing rules and constraints.
7. **Post-route optimization** — Optimize the design for applicable timing and electrical constraints.
8. **Static timing analysis (STA)** — Review setup and hold timing against the SDC constraints.
9. **GDSII stream-out** — Export the physical layout to GDSII after the required implementation checks.

### Timing and final layout

The final timing reports should be checked to confirm that the required paths meet timing constraints. In particular, review setup and hold results; a layout screenshot by itself does not prove timing closure. DRC/LVS status should be stated only if those verification runs were performed and their results are available.

![Cadence Innovus physical implementation of the cache controller](images/innovus_output.png)

*Figure 3. Cadence Innovus physical-design view showing the implemented cache controller, standard-cell placement, and routing.*

## Key Files

| File or directory | Role |
|---|---|
| `cache_controller.sv` | Cache controller RTL |
| `cache_controller_tb.sv` | RTL testbench |
| `cache.tcl` | Genus synthesis flow script |
| `genus.cmd` | Genus command/script artifact |
| `genus.log` | Synthesis log |
| `cache_controller_netlist.sv` | Synthesized netlist artifact |
| `cache_controller_final_netlist.sv` | Final/optimized netlist artifact |
| `cache_controller.sdc` | Timing constraints, as used by the flow |
| `cache_controller_output.sdc` | Exported/output constraints, if generated by the flow |
| `innovus.cmd` | Innovus command/script artifact |
| `innovus.log` / `innovus.logv` | Physical-design logs |
| `power.rpt` | Power report artifact |
| `timingReports/`, `timingReports1/` | Timing report directories |
| `streamOut.map` | Stream-out layer mapping file, if used by the configured flow |

File names and extensions can be tool-specific. Use the scripts and logs to identify which artifacts are the final outputs of each stage.

## Reproducing the Flow

The following are the tool entry points used in this project. They require a configured Cadence environment, appropriate licenses, and access to the required technology and standard-cell libraries.

### 1. Run RTL simulation

Compile and simulate `cache_controller.sv` and `cache_controller_tb.sv` with the configured Incisive setup, then inspect the generated waveform in SimVision.

### 2. Run synthesis

```bash
genus -f cache.tcl
```

Review `genus.log` and confirm the generated netlist, constraints, and reports.

### 3. Launch physical design

```bash
innovus -gui
```

Load the synthesized netlist, the applicable SDC, and required technology/library files. Run the configured floorplanning, placement, CTS, routing, optimization, and timing-analysis steps.

### 4. Generate GDSII

Run the configured stream-out procedure and verify that the resulting file is a valid GDSII layout. Keep the final stream-out log and relevant timing/physical-verification reports with the deliverables.

## Repository Images

The three screenshots embedded above document the main implementation stages:

- `images/incisive_output.png` — RTL simulation waveform
- `images/genus_output.png` — Genus synthesis view
- `images/innovus_output.png` — Innovus physical-design view

## Project Team

- Rajavarapu Giridharam
- P. Prabhu Sai
- G. Mohan Sai Balaji
- M. V. S. Anand Ganesh

**Department:** Electronics and Communication Engineering  
**Institution:** KL Deemed to be University  
**Academic Year:** 2026–2027

## Project Summary

This project demonstrates the digital implementation flow of a direct-mapped cache controller using SystemVerilog and Cadence EDA tools: functional RTL simulation with Incisive/SimVision, logic synthesis with Genus, and physical implementation with Innovus through GDSII stream-out.

**Domains:** Digital VLSI Design · SystemVerilog · RTL Verification · Logic Synthesis · Physical Design · RTL-to-GDSII
