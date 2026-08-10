# Simple 8-bit CPU using Verilog

## Overview

This project implements a simple 8-bit CPU using Verilog HDL.

The CPU contains:

* 8-bit accumulator register
* 8-bit program counter
* 8-bit instruction register
* 8-bit ALU
* 256 × 8-bit memory
* Control unit

## Instruction Set

| Opcode | Instruction | Description                     |
| ------ | ----------- | ------------------------------- |
| `00`   | NOP         | No operation                    |
| `01`   | LDI         | Load immediate value            |
| `02`   | ADD         | Add value to accumulator        |
| `03`   | SUB         | Subtract value from accumulator |
| `04`   | OUT         | Display accumulator             |
| `FF`   | HLT         | Halt CPU                        |

## CPU Operation

The CPU works in three basic stages:

1. Fetch the instruction from memory.
2. Decode the instruction.
3. Execute the instruction.

## Example Program

```text
LDI  5
ADD  3
OUT
HLT
```

Expected accumulator result:

```text
5 + 3 = 8
```

## Tools

* Verilog HDL
* Icarus Verilog
* GTKWave
* GitHub

## Simulation

Compile:

```bash
iverilog -o cpu_sim src/cpu_8bit.v tb/cpu_8bit_tb.v
```

Run:

```bash
vvp cpu_sim
```

View waveform:

```bash
gtkwave waveform.vcd
```

## Expected Output

```text
Accumulator = 05
Accumulator = 08
CPU Halted
```
