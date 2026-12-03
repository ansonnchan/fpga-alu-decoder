# fpga-alu-decoder

A RISC-V ALU control decoder in structural SystemVerilog. It is simulated with a self-checking testbench and runs on a Terasic DE10-Lite FPGA.

This is my work for **Lab 2 of CPEN 211 (UBC, 2025W)**. The lab handout isn't included in this repo.

> **Academic integrity:** This repo is a personal portfolio of my own coursework. It's here to show what I built and learned, not as a solution for others. If you're taking CPEN 211, please don't copy this code into your submission. Course materials belong to their authors, so please don't redistribute them.
>
> This repository may be taken down or made private at any time at the request of the UBC Department of Electrical and Computer Engineering (ECE) or the CPEN 211 teaching team.

## Demo

Flipping SW6–SW0 on the DE10-Lite and reading `ALUControl` on LEDR2–LEDR0:

https://github.com/user-attachments/assets/48665a05-89ab-474d-a090-3a12d269982b


### RTL Viewer

The synthesized netlist in Quartus matches the hand-derived gate schematic:

![Quartus RTL Viewer of aludec](assets/Quartus-RTL-equations.png)

### Simulation

The self-checking testbench ([`src/testbench.sv`](src/testbench.sv)) applies all 128 input combinations from [`src/testbench.tv`](src/testbench.tv). It applies one vector per clock cycle and compares `ALUControl` to the expected value on each falling edge. In Questa, every vector passes:

![Questa transcript: 128 tests completed with 0 errors](assets/questa-transcript.png)

The waveform shows the inputs sweeping through ALUOp `00` → `01` → `10` → `11`, with `ALUControl` matching `ALUControlExpected` the whole way:

![Questa waveform of the full 128-vector run](assets/questa-waveforms.png)

## What it does

In a RISC-V processor, the ALU decoder takes a few instruction fields and tells the ALU which operation to run. It's purely combinational: 7 input bits in, 3 output bits out.

| ALUOp | funct3 | {op[5], funct7[5]} | ALUControl | Operation |
|---|---|---|---|---|
| 00 | x | x | 000 | add (loads/stores) |
| 01 | x | x | 001 | subtract (branches) |
| 10 | 000 | 00, 01, 10 | 000 | add |
| 10 | 000 | 11 | 001 | subtract |
| 10 | 010 | x | 101 | set less than |
| 10 | 110 | x | 011 | or |
| 10 | 111 | x | 010 | and |
| other | | | 000 | unused |

## Hardware setup

- **Board:** Terasic DE10-Lite
- **FPGA:** Intel MAX 10, `10M50DAF484C7G` (484-pin FBGA, speed grade 7)
- **Programming:** onboard USB-Blaster over a USB type-B cable

Inputs come from the slide switches and outputs go to the red LEDs, all at 3.3-V LVTTL:

| Signal | Board | FPGA pin |
|---|---|---|
| `ALUOp[1:0]` | SW6, SW5 | A13, B12 |
| `funct3[2:0]` | SW4, SW3, SW2 | A12, C12, D12 |
| `opb5` | SW1 | C11 |
| `funct7b5` | SW0 | C10 |
| `ALUControl[2:0]` | LEDR2, LEDR1, LEDR0 | A10, A9, A8 |

## Toolchain

- **Quartus Prime Lite 24.1**: synthesis, pin assignment, RTL Viewer checks and programming the board
- **Questa (Intel FPGA Starter Edition)**: simulation

### Simulate (Questa)

1. Create a Questa project in `src/` and add `aludec.sv` and `testbench.sv`.
2. Compile All, then start simulating `testbench` with full visibility turned on.
3. Run `run 2000` in the Transcript pane. It should print `128 tests completed with 0 errors`.

### Build and program (Quartus)

1. Open `aludec.qpf` from the repo root. The device, top-level entity and pin assignments are already set in `aludec.qsf`. If you start a fresh project, run **Tools → Tcl Scripts → `src/pins.tcl`** to apply the pins.
2. Start Compilation, then check the circuit in **Tools → Netlist Viewers → RTL Viewer**.
3. Open **Tools → Programmer**, choose **USB-Blaster** under Hardware Setup, and load `output_files/aludec.sof`.
4. Flip SW6–SW0 and read the result on LEDR2–LEDR0.
