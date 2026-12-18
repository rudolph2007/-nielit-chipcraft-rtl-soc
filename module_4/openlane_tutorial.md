# OpenLane v1.0.2 RTL-to-GDS Flow Guide (`sky130A`)

Complete step-by-step instructions to create, configure, run, and verify a design in OpenLane—including KLayout GDS inspection and SPEF parasitic verification.

---

## 1. Create the Design Directory Structure

Navigate to your OpenLane workspace and create the design folder along with its `src/` subdirectory:

```bash
cd ~/chipcraft_project/labs/openlane
mkdir -p designs/decoder/src
```

*(Replace `decoder` with your module name for future designs.)*

Expected folder layout:
```text
designs/decoder/
├── config.json
└── src/
    └── decoder.v
```

---

## 2. Create the Verilog Source File (`src/decoder.v`)

Place your RTL code inside `src/`. Make sure the top-level `module` name matches `DESIGN_NAME` in `config.json`.

```bash
cat << 'EOF' > designs/decoder/src/decoder.v
module decoder (
    input  wire [3:0]  a,
    output reg  [15:0] y
);
    always @(*) begin
        case (a)
            4'b0000: y = 16'b0000000000000001;
            4'b0001: y = 16'b0000000000000010;
            4'b0010: y = 16'b0000000000000100;
            4'b0011: y = 16'b0000000000001000;
            4'b0100: y = 16'b0000000000010000;
            4'b0101: y = 16'b0000000000100000;
            4'b0110: y = 16'b0000000001000000;
            4'b0111: y = 16'b0000000010000000;
            4'b1000: y = 16'b0000000100000000;
            4'b1001: y = 16'b0000001000000000;
            4'b1010: y = 16'b0000010000000000;
            4'b1011: y = 16'b0000100000000000;
            4'b1100: y = 16'b0001000000000000;
            4'b1101: y = 16'b0010000000000000;
            4'b1110: y = 16'b0100000000000000;
            4'b1111: y = 16'b1000000000000000;
            default: y = 16'b0000000000000000;
        endcase
    end
endmodule
EOF
```

> **Note:** If editing with `vi`/`vim`, press `i` to enter **Insert mode** before pasting so leading lines are not truncated.

---

## 3. Create the Configuration File (`config.json`)

Create `config.json` directly inside `designs/decoder/`.

### Option A: Combinational Design (No Clock)
```bash
cat << 'EOF' > designs/decoder/config.json
{
    "DESIGN_NAME": "decoder",
    "VERILOG_FILES": "dir::src/*.v",
    "RUN_CTS": false,
    "CLOCK_PORT": null,
    "PL_RANDOM_GLB_PLACEMENT": true,
    "FP_SIZING": "absolute",
    "DIE_AREA": "0 0 34.5 57.12",
    "PL_TARGET_DENSITY": 0.75,
    "FP_PDN_AUTO_ADJUST": false,
    "FP_PDN_VPITCH": 25,
    "FP_PDN_HPITCH": 25,
    "FP_PDN_VOFFSET": 5,
    "FP_PDN_HOFFSET": 5,
    "DIODE_INSERTION_STRATEGY": 3
}
EOF
```

### Option B: Sequential Design (With Clock)
For clocked circuits, enable Clock Tree Synthesis (`RUN_CTS`) and specify `CLOCK_PORT` and `CLOCK_PERIOD` (in nanoseconds):
```json
{
    "DESIGN_NAME": "your_design_name",
    "VERILOG_FILES": "dir::src/*.v",
    "CLOCK_PORT": "clk",
    "CLOCK_PERIOD": 10.0,
    "RUN_CTS": true,
    "FP_SIZING": "absolute",
    "DIE_AREA": "0 0 50 50",
    "PL_TARGET_DENSITY": 0.75,
    "FP_PDN_AUTO_ADJUST": false,
    "FP_PDN_VPITCH": 25,
    "FP_PDN_HPITCH": 25,
    "FP_PDN_VOFFSET": 5,
    "FP_PDN_HOFFSET": 5,
    "DIODE_INSERTION_STRATEGY": 3
}
```

---

## 4. Run the OpenLane RTL-to-GDS Flow

Run `/openlane/flow.tcl` and pass the full path to your design folder:

```bash
/openlane/flow.tcl -design ~/chipcraft_project/labs/openlane/designs/decoder
```

---

## 5. Verify Reports & View GDS Layout

All generated files are stored under `designs/decoder/runs/RUN_<timestamp>/`.

### Key Output Files
| Path | Description |
| :--- | :--- |
| `results/final/gds/decoder.gds` | Final GDSII physical layout |
| `results/final/spef/decoder.spef` | Nominal RC parasitic extraction file |
| `results/final/spef/multicorner/` | Min/Max/Nom corner SPEF files |
| `reports/manufacturability.rpt` | DRC, LVS, and antenna violation summary |
| `reports/metrics.csv` | Area, standard cell count, wirelength, and timing metrics |
| `logs/synthesis/linter.log` | Verilator syntax/lint diagnostics |

### Check DRC & LVS Signoff
```bash
cat ~/chipcraft_project/labs/openlane/designs/decoder/runs/RUN_*/reports/manufacturability.rpt
```

### Inspect Layout in KLayout
```bash
klayout ~/chipcraft_project/labs/openlane/designs/decoder/runs/RUN_*/results/final/gds/decoder.gds
```

> **KLayout Tip:** Press **`*` (`Shift + 8`)** inside KLayout to expand all hierarchy levels (`0 .. *`) and view internal standard-cell transistors and metal layers.

---

## 6. Inspect Generated SPEF Parasitic Files

OpenLane extracts parasitic resistance and capacitance (`*CAP`, `*RES`) after detailed routing.

### Locate Nominal & Multicorner SPEF Files
```bash
# Check nominal SPEF and multicorner folder
ls -lh ~/chipcraft_project/labs/openlane/designs/decoder/runs/RUN_*/results/final/spef/

# Check min/max corner SPEF files
ls -lh ~/chipcraft_project/labs/openlane/designs/decoder/runs/RUN_*/results/final/spef/multicorner/
```

### View SPEF Contents
```bash
# View header, units (*T_UNIT, *C_UNIT, *R_UNIT), and *NAME_MAP
head -n 50 ~/chipcraft_project/labs/openlane/designs/decoder/runs/RUN_*/results/final/spef/decoder.spef

# View RC parasitic blocks (*D_NET, *CONN, *CAP, *RES) for routed nets
grep -A 15 "^\*D_NET" ~/chipcraft_project/labs/openlane/designs/decoder/runs/RUN_*/results/final/spef/decoder.spef | head -n 45

# Browse the full file interactively (press 'q' to exit)
less ~/chipcraft_project/labs/openlane/designs/decoder/runs/RUN_*/results/final/spef/decoder.spef
```

### Analyze Extracted Nets & Capacitances
```bash
# Count total extracted nets
grep -c "^\*D_NET" ~/chipcraft_project/labs/openlane/designs/decoder/runs/RUN_*/results/final/spef/decoder.spef

# List top 10 nets by total lumped capacitance
grep "^\*D_NET" ~/chipcraft_project/labs/openlane/designs/decoder/runs/RUN_*/results/final/spef/decoder.spef | sort -k3 -nr | head -n 10

# Check OpenROAD RC extraction (rcx) logs
cat ~/chipcraft_project/labs/openlane/designs/decoder/runs/RUN_*/logs/routing/*rcx*.log
```

---

## 7. Quick Troubleshooting

| Error | Cause | Fix |
| :--- | :--- | :--- |
| `bash: ./flow.tcl: No such file or directory` | `flow.tcl` is installed globally, not in the lab folder | Run `/openlane/flow.tcl` instead of `./flow.tcl` |
| `[ERROR]: Design ... not found` | Missing `/designs/` in the path | Pass the full path: `.../labs/openlane/designs/<design>` |
| `JSONDecodeError: Expecting value` | Empty or malformed `config.json` | Ensure valid JSON with no missing `{`, trailing commas, or comments |
| `Step 0 (verilator_lint_check) failed` | Syntax or lint issue in `.v` file | Inspect `logs/synthesis/linter.log` inside the latest `RUN_*` folder |
