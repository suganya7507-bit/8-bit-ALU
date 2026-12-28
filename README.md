
# 8-bit ALU | RTL Design and Functional Verification

An 8-bit Arithmetic Logic Unit (ALU) implemented using Verilog HDL, supporting eight arithmetic and logical operations with four status flags.

The project demonstrates combinational RTL design, self-checking testbench development, exhaustive binary input testing and waveform analysis using open-source EDA tools.

## Project Objectives

- Design an 8-bit combinational ALU using Verilog HDL.
- Implement arithmetic, logical and shift operations.
- Generate carry, overflow, zero and negative flags.
- Develop directed and exhaustive testbenches.
- Analyse signal behaviour using GTKWave.

## ALU Architecture

```text
                  +-------------------+
A [7:0] --------->|                   |----> Result [7:0]
B [7:0] --------->|     8-bit ALU     |----> Carry
Opcode [2:0] ---->|                   |----> Overflow
                  |   Combinational   |----> Zero
                  |       Logic       |----> Negative
                  +-------------------+
```

## Supported Operations

| Opcode | Operation | Description |
|--------|-----------|-------------|
| 000 | ADD | A + B |
| 001 | SUB | A - B |
| 010 | AND | A & B |
| 011 | OR | A \| B |
| 100 | XOR | A ^ B |
| 101 | NOT | ~A |
| 110 | LSHIFT | A << 1 |
| 111 | RSHIFT | A >> 1 |

## Status Flags

| Flag | Description |
|------|-------------|
| Carry | Addition carry-out, subtraction no-borrow, or shifted-out bit |
| Overflow | Signed arithmetic result exceeds the range -128 to +127 |
| Zero | Result is equal to zero |
| Negative | Most significant bit of the result is 1 |

Carry and overflow are cleared for operations where they are not applicable.

## Tools and Technologies

- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code
- Git and GitHub

## Verification Methodology

### Directed Functional Verification

A self-checking testbench containing 14 directed test cases was developed to verify:

- All eight ALU operations
- Addition carry
- Addition and subtraction overflow
- Subtraction borrow behaviour
- Zero and negative flags
- Left and right shift carry

The testbench automatically compares actual and expected outputs and reports PASS or FAIL.

### Exhaustive Functional Verification

A separate testbench uses nested loops to exercise every binary combination of the two operands and opcode.

Total input combinations:

256 x 256 x 8 = 524,288

All five outputs are compared against an expected-output reference model.

The reference model uses mathematical range checking for signed overflow.

### Verification Evidence

![Exhaustive Verification](exhaustive_verification.png)

## Waveform Analysis

GTKWave is used to visualise operand values, opcode transitions, ALU results and status flags.

![ALU Waveform](alu_waveform.png)

## Repository Structure

```text
8-bit-ALU/
├── alu.v
├── alu_tb.v
├── alu_exhaustive_tb.v
├── alu.vcd
├── alu_waveform.gtkw
├── alu_waveform.png
├── exhaustive_verification.png
├── .gitignore
└── README.md
```

## How to Run

### Directed Simulation

```bash
iverilog -s alu_tb -o alu_sim.vvp alu.v alu_tb.v
vvp alu_sim.vvp
```

### Exhaustive Simulation

```bash
iverilog -s alu_exhaustive_tb -o alu_exhaustive.vvp alu.v alu_exhaustive_tb.v
vvp alu_exhaustive.vvp
```

### Waveform Visualisation

```bash
gtkwave alu.vcd
```

## Key Learning Outcomes

- Combinational circuit design
- Verilog module declarations and port mapping
- Arithmetic and bitwise operations
- Signed and unsigned number representation
- Carry and overflow detection
- DUT instantiation
- Self-checking verification tasks
- Exhaustive test stimulus generation
- Waveform debugging and analysis

## Project Scope

This project focuses on RTL-level functional design and simulation. Physical synthesis, timing analysis, FPGA implementation and ASIC implementation are outside its current scope.

## Future Enhancements

- Parameterised ALU architecture
- Additional arithmetic operations
- SystemVerilog assertions
- FPGA implementation
- Synthesis and timing analysis

## Author

**Suganya S**

B.E. Electronics and Communication Engineering

Sathyabama Institute of Science and Technology

Interests: VLSI, RTL Design, Digital Electronics and Semiconductor Technology
