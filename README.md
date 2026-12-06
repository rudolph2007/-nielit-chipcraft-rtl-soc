# NIELIT ChipCraft: RTL, IP Integration & SoC Signoff

Hands-on RTL design, verification, synthesis, and physical design labs completed as part of the 90-hour **ChipCraft** program by NIELIT CoE Noida (MeitY).

## 🛠 Tools & Environment
* **HDL & Simulation:** Verilog HDL, Icarus Verilog (`iverilog`), GTKWave
* **Synthesis & STA:** Yosys, OpenSTA
* **Physical Design & Signoff:** OpenLane, Magic, Netgen
* **Editor & Version Control:** VS Code, Git/GitHub

## 📂 Repository Structure
* `01_rtl_design/` — Combinational & sequential Verilog modules with self-checking testbenches
* `02_ip_integration/` — Bus interfaces (AXI) and RISC-V SoC subsystem integration
* `03_synthesis_sta/` — Gate-level synthesis scripts, SDC constraints, and timing reports
* `04_physical_design/` — Floorplanning, placement, routing configs, and GDSII layout views
* `images/` — Simulation waveforms (GTKWave) and layout screenshots

## 📈 Course Progress
- [ ] **Module 1:** RTL Design & Functional Verification
- [ ] **Module 2:** IP Integration & Bus Protocols
- [ ] **Module 3:** CDC & RDC Handling
- [ ] **Module 4:** Logic Synthesis & Static Timing Analysis (STA)
- [ ] **Module 5:** Physical Design (Floorplan to Routing)
- [ ] **Module 6:** Physical Verification (DRC/LVS) & GDSII Signoff

## ▶️ How to Run Simulations Locally
To compile and view waveforms for any module using Icarus Verilog and GTKWave:

```bash
# Compile design and testbench
iverilog -o sim.out <design_file>.v <testbench_file>.v

# Run simulation to generate VCD dump
vvp sim.out

# Open waveform in GTKWave
gtkwave wave.vcd
```

## 📸 Sample Waveforms & Layouts
*(Add screenshots of your GTKWave simulations and OpenLane layouts here as you complete each lab)*
