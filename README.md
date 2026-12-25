# SWYNEX VLSI Internship — Task 2
## Digital Controller (Verilog HDL)

### 1. Project Overview
This task implements and validates a small synthesizable digital controller using Verilog HDL. The supplied practice dataset contains 16 synthetic test cases.

### 2. Objective
Implement a clocked digital controller and verify its output against the expected results from the practice data.

### 3. Logic Specification
At each rising edge of `clk`:
- If `reset = 1`, `output_y` is set to `0`.
- Otherwise, `output_y` is assigned `enable & input_a & input_b`.

**Boolean expression (when reset is inactive):**

`output_y(next) = enable AND input_a AND input_b`

### 4. Input and Output Signals

| Signal | Direction | Description |
|---|---|---|
| `clk` | Input | Clock; output updates on rising edge |
| `reset` | Input | Active-high synchronous reset |
| `enable` | Input | Enables the logic condition |
| `input_a` | Input | Logic input A |
| `input_b` | Input | Logic input B |
| `output_y` | Output | Registered controller output |

### 5. Files in This Repository
- `digital_controller.v` — synthesizable RTL design
- `digital_controller_tb.v` — Verilog testbench
- `practice-data.csv` — supplied synthetic practice cases
- `validation-results.csv` — validation results table (if included)
- `SWYNEX_Task2_Validation_Report.pdf` — formatted validation report
- `simulation-screenshots/` — waveform and console evidence (if included)

### 6. Simulation and Validation
The testbench checks all 16 practice-data input combinations and includes two extra simulation checks:
- `EXTRA-01`: unknown (`X`) input simulation
- `EXTRA-02`: high-impedance (`Z`) input simulation

The Vivado simulation console screenshot provided for this task displays **ALL 18 CHECKS PASSED**.

### 7. Tools Used
- Verilog HDL
- Xilinx Vivado — Behavioral Simulation
- GitHub for source and deliverable submission

### 8. Assumptions and Limitations
- Practice data is synthetic and used only for this simulated assignment.
- The design is synchronous; output changes at a rising clock edge.
- `X` and `Z` checks are simulation-only cases and do not represent ordinary physical binary values in synthesized hardware.
- Validation evidence should be reviewed alongside the included simulation screenshots.

### 9. Conclusion
The digital controller RTL was simulated with the supplied 16 practice cases and two additional simulation checks. The recorded Vivado console result indicates that all 18 checks passed.
