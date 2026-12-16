# Verilog Learning

My practice projects in Verilog, simulated with Icarus Verilog.

## Projects
- 01_gates: AND, OR, XOR and NOT gates with an exhaustive testbench

## How to run a project
    cd 01_gates
    iverilog -g2012 -o sim gates.v tb_gates.v
    vvp sim
