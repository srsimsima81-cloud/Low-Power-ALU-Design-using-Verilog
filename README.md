# Low-Power ALU Design using Verilog

## Overview

This project implements a parameterized low-power Arithmetic Logic Unit (ALU) using Verilog HDL. The design supports multiple arithmetic and logical operations while demonstrating low-power design concepts such as operand isolation.

The project is fully simulation-based and can be completed without FPGA hardware.

---

## Features

* Parameterized ALU width
* Arithmetic operations
* Logical operations
* Shift operations
* Compare operation
* Carry flag generation
* Zero flag generation
* Negative flag generation
* Overflow detection
* Operand isolation
* Low-power enable mode

---

## Supported Operations

| Opcode | Operation   |
| ------ | ----------- |
| 0000   | ADD         |
| 0001   | SUB         |
| 0010   | AND         |
| 0011   | OR          |
| 0100   | XOR         |
| 0101   | NOT A       |
| 0110   | SHIFT LEFT  |
| 0111   | SHIFT RIGHT |
| 1000   | INCREMENT   |
| 1001   | DECREMENT   |
| 1010   | COMPARE     |

---

## Project Structure

```text
Low-Power-ALU-Verilog/

├── rtl/
│   └── low_power_alu.v

├── tb/
│   └── alu_tb.v

├── simulation/
│   └── alu_sim

├── waveforms/
│   └── alu.vcd

├── reports/
│   └── report.txt

├── README.md

└── .gitignore
```

---

## Low-Power Technique

The ALU uses operand isolation.

When:

```verilog
enable = 0;
```

the input operands are isolated:

```verilog
A_iso = 0;
B_iso = 0;
```

This reduces unnecessary switching activity and demonstrates low-power RTL concepts.

---

## Simulation

Compile:

```bash
iverilog -o simulation/alu_sim rtl/low_power_alu.v tb/alu_tb.v
```

Run:

```bash
vvp simulation/alu_sim
```

Open waveform:

```bash
gtkwave waveforms/alu.vcd
```

---

## Sample Waveform Verification

* ADD operation
* SUB operation
* AND operation
* OR operation
* XOR operation
* COMPARE operation
* Low-power mode

---

## Tools Used

* Verilog HDL
* Visual Studio Code
* Icarus Verilog
* GTKWave

---

## Applications

* Microprocessors
* Embedded systems
* IoT devices
* DSP processors
* Mobile processors
* Digital systems
* VLSI design education

---

## Future Improvements

* Clock gating
* Pipelined ALU
* FPGA implementation
* Power estimation using SAIF
* Synthesis using Yosys
* Timing analysis

---

