# Task 01: Specify Logic (VLSI Design Internship)

All data is synthetic practice data.

## Logic
y = (NOT reset) AND enable AND input_a AND input_b

| reset | enable | input_a | input_b | y |
|---|---|---|---|---|
| 1 | X | X | X | 0 |
| 0 | 0 | X | X | 0 |
| 0 | 1 | 0 | X | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 | 1 |

(X = don't care. All 16 rows: output/truth_table.csv)

## Clock and reset assumptions
These are design assumptions; the supplied data has no clock column.
1. Single clock, rising-edge triggered, 10 ns period (simulation only).
2. Reset is synchronous and active-high, and overrides enable.
3. Output is registered: it updates on the rising edge after inputs are applied.
4. Inputs change on the falling edge, so they are stable at the rising edge.
5. A reset pulse must cover a rising edge, otherwise it is ignored.
6. enable=0 drives y to 0 (it does not hold the previous value).

## Workflow (original to output)
input/practice-data.csv -> derive logic rule -> truth_table.csv -> controller.v -> tb_controller.v -> simulation_log.txt -> validation-results.csv

## Reproduce
Tool: Icarus Verilog 12.0 (also usable on EDA Playground).

    iverilog -o sim src/controller.v src/tb_controller.v
    vvp sim

## Input notes and changes
- input/practice-data.csv is the original supplied file, unchanged.
- All 16 expected_output values match output/truth_table.csv.
- Added a waveform dump line to the testbench.

## Evidence
- validation/simulation_log.txt: test results (Icarus Verilog).
- validation/waveform_edaplayground.png: waveform from EDA Playground.
- validation/validation-results.csv: three validation cases.

## Limitations
- Simulation only: no synthesis, timing analysis or hardware test.
- The x-value check is a simulation behaviour; real hardware resolves to 0 or 1.
