# Verilog Learning

My journey learning Verilog HDL, built step by step with Icarus Verilog on macOS.
Each folder has a design (`.v`) and a testbench (`tb_*.v`).

## Projects

| # | Folder | What it is |
|---|--------|-----------|
| 01 | `01_gates` | Basic logic gates |
| 02 | `02_majority3` | 3-input majority voter |
| 03 | `03_comparator` | 2-bit comparator |
| 04 | `04_adder4` | 4-bit ripple-carry adder (built from full adders) |
| 05 | `05_mux4` | 4:1 multiplexer |
| 06 | `06_decoder` | Decoder |
| 07 | `07_priority_encoder` | Priority encoder |
| 08 | `08_parity` | Parity generator (even parity) |
| 09 | `09_dff` | D flip-flop with synchronous reset |
| 10 | `10_counter4` | 4-bit counter with enable and reset |
| 11 | `11_shift_reg` | 4-bit shift register |
| 12 | `12_clk_div` | Clock divider (÷2, ÷4, ÷8) |

## How to run

```
cd <project folder>
rm -f sim && iverilog -g2012 -o sim <design>.v <testbench>.v && vvp sim
```

## Tools

- Icarus Verilog 13
- VS Code
- Git and GitHub

## Concepts covered

Combinational logic (`assign`, `always @(*)`), sequential logic (`always @(posedge clk)`),
blocking vs non-blocking assignments, testbenches, module instantiation.# Verilog Learning

My practice projects in Verilog, simulated with Icarus Verilog.

## Projects
- 01_gates: AND, OR, XOR and NOT gates with an exhaustive testbench

## How to run a project
    cd 01_gates
    iverilog -g2012 -o sim gates.v tb_gates.v
    vvp sim
