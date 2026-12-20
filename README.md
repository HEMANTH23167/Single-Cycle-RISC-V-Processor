# Single-Cycle RISC-V Processor (RV32I)

## Overview

This project implements a **32-bit Single-Cycle RISC-V Processor** using Verilog HDL, supporting a broad subset of the RISC-V Integer Instruction Set Architecture (RV32I).

The processor follows a modular datapath architecture in which instruction fetch, decode, execution, memory access, and write-back are completed within a single clock cycle.

The design incorporates dedicated modules for instruction decoding, control signal generation, register operations, arithmetic and logic operations, memory access, branch evaluation, and program counter management.

The project also includes module-level testbenches, processor-level functional verification infrastructure, and JasperGold Superlint-based RTL analysis.

## Key Features

- 32-bit RISC-V processor architecture.
- Single-cycle instruction execution.
- Modular Verilog RTL implementation.
- 32 general-purpose registers (x0–x31).
- Arithmetic and Logical Unit (ALU).
- Immediate generation for different instruction formats.
- Instruction and data memory.
- Conditional branch and jump support.
- Load and store operations.
- Dedicated control and ALU control units.
- Module-level and processor-level verification infrastructure.
- JasperGold Superlint analysis.

## Supported Instruction Set

The processor RTL implements the following RV32I instruction categories.

### 1. R-Type Instructions

| Instruction | Description |
|---|---|
| ADD | Addition |
| SUB | Subtraction |
| AND | Bitwise AND |
| OR | Bitwise OR |
| XOR | Bitwise XOR |
| SLL | Shift Left Logical |
| SRL | Shift Right Logical |
| SRA | Shift Right Arithmetic |
| SLT | Set Less Than (Signed) |
| SLTU | Set Less Than (Unsigned) |

### 2. I-Type Instructions

| Instruction | Description |
|---|---|
| ADDI | Add Immediate |
| XORI | XOR Immediate |
| ORI | OR Immediate |
| ANDI | AND Immediate |
| SLTI | Set Less Than Immediate |
| SLTIU | Set Less Than Immediate Unsigned |
| SLLI | Shift Left Logical Immediate |
| SRLI | Shift Right Logical Immediate |
| SRAI | Shift Right Arithmetic Immediate |

### 3. Load Instructions

| Instruction | Description |
|---|---|
| LB | Load Byte |
| LH | Load Halfword |
| LW | Load Word |
| LBU | Load Byte Unsigned |
| LHU | Load Halfword Unsigned |

### 4. Store Instructions

| Instruction | Description |
|---|---|
| SB | Store Byte |
| SH | Store Halfword |
| SW | Store Word |

### 5. Branch Instructions

| Instruction | Description |
|---|---|
| BEQ | Branch if Equal |
| BNE | Branch if Not Equal |
| BLT | Branch if Less Than (Signed) |
| BGE | Branch if Greater Than or Equal (Signed) |
| BLTU | Branch if Less Than (Unsigned) |
| BGEU | Branch if Greater Than or Equal (Unsigned) |

### 6. U-Type Instructions

| Instruction | Description |
|---|---|
| LUI | Load Upper Immediate |
| AUIPC | Add Upper Immediate to PC |

### 7. J-Type Instructions

| Instruction | Description |
|---|---|
| JAL | Jump and Link |
| JALR | Jump and Link Register |

*Note: The instruction list reflects the decoding and control functionality present in the RTL. Complete functional correctness of every instruction requires corresponding simulation validation.*

## Processor Architecture

The processor follows a classic single-cycle datapath architecture.

### Functional Stages

**1. Instruction Fetch**

- Program Counter maintains the address of the current instruction.
- Instruction Memory provides the corresponding 32-bit instruction.
- PC Adder calculates the next sequential address (PC + 4).

**2. Instruction Decode**

- Decoder extracts opcode, source registers, destination register, and instruction fields.
- Control Unit generates the required control signals.
- Register File provides source operand values.
- Immediate Generator constructs sign-extended or appropriately formatted immediate values.

**3. Instruction Execution**

- ALU Control determines the required arithmetic or logical operation.
- ALU performs arithmetic, logical, and comparison operations.
- ALU Operand MUX selects between register data and immediate values.
- Branch Unit evaluates conditional branch instructions.
- Branch Adder calculates branch target addresses.

**4. Memory Access**

- Data Memory handles load and store operations.
- Memory access is controlled using memory read and write signals.

**5. Write Back**

- Write-back MUX selects the appropriate result.
- Results are written into the destination register.
- PC selection logic supports sequential execution, branches, and jumps.

## RTL Module Description

| RTL Module | Function |
|---|---|
| `top_n.v` | Integrates all processor components |
| `pc_n.v` | Stores the current program counter |
| `pc_adder_n.v` | Calculates PC + 4 |
| `pc_mux_n.v` | Selects the next program counter |
| `inst_mem_n.v` | Stores and supplies instructions |
| `decode_n.v` | Decodes instruction fields |
| `cntr_n.v` | Generates processor control signals |
| `gpr_n.v` | Implements the general-purpose register file |
| `imm_gen_n.v` | Generates instruction immediates |
| `alu_control_n.v` | Generates ALU operation selection signals |
| `alu_n.v` | Performs arithmetic and logical operations |
| `alu_src_mux_n.v` | Selects the second ALU operand |
| `branch_adder_n.v` | Calculates branch target addresses |
| `branch_unit_n.v` | Evaluates branch conditions |
| `data_mem_n.v` | Implements data memory |
| `wb_mux_n.v` | Selects data for register write-back |

## Repository Structure

```text
hemanth23167-single-cycle-risc-v-processor/
│
├── RTL/
│   ├── alu_control_n.v
│   ├── alu_n.v
│   ├── alu_src_mux_n.v
│   ├── branch_adder_n.v
│   ├── branch_unit_n.v
│   ├── cntr_n.v
│   ├── data_mem_n.v
│   ├── decode_n.v
│   ├── gpr_n.v
│   ├── imm_gen_n.v
│   ├── inst_mem_n.v
│   ├── pc_adder_n.v
│   ├── pc_mux_n.v
│   ├── pc_n.v
│   ├── top_n.v
│   └── wb_mux_n.v
│
├── Testbench/
│   ├── alu_tb.v
│   ├── cntr_tb.v
│   ├── damux_tb.v
│   ├── data_mem_tb.v
│   ├── decoder_tb.v
│   ├── gpr_tb.v
│   ├── inst_mem_tb.v
│   ├── mux_tb.v
│   ├── pc_tb.v
│   ├── sign_tb.v
│   └── top_tb.v
│
├── Functional_Verification/
│   └── RV32I_Functional_Verification_Report.xlsx
│
├── Formal_Verification/
│   ├── filelist.f
│   ├── lint_report.txt
│   └── run_superlint.tcl
│
├── Results/
│   ├── lint_report.txt
│   ├── rv32i_02_2
│   └── Temp/
│
├── sources/
│   ├── data_mem.hex
│   ├── gpr.hex
│   └── temp
│
└── README.md
```

## Verification

The project includes both functional and formal RTL verification infrastructure.

### 1. Functional Verification

Individual RTL modules have dedicated testbenches to evaluate their functionality.

The verification environment includes testbenches for:

- ALU operations.
- Control signal generation.
- Instruction decoding.
- Register file read and write operations.
- Instruction memory access.
- Data memory operations.
- Multiplexer selection.
- Program counter operation.
- Immediate generation.
- Processor-level execution.

### 2. Processor-Level Verification

The top-level testbench integrates the processor and checks register values after executing the instruction sequence.

### 3. Formal Verification

JasperGold Superlint is included for static RTL analysis.

The repository contains:
- Superlint configuration TCL script.
- RTL filelist.
- Generated lint report.

The supplied lint report records seven waived dead-code findings, with zero reported errors and warnings.

These results represent the supplied lint run and do not establish complete functional correctness.

## Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| Verilog HDL | RTL design |
| Cadence Xcelium / irun | Functional simulation environment |
| JasperGold | Formal lint and RTL analysis |
| RISC-V RV32I | Processor instruction set architecture |

## Design Characteristics

| Parameter | Description |
|---|---|
| Processor Architecture | RISC-V |
| ISA | RV32I subset |
| Data Width | 32 bits |
| Register File | 32 × 32-bit registers |
| Execution Model | Single Cycle |
| RTL Language | Verilog |
| Pipeline | Not implemented |
| Hazard Detection | Not implemented |

## Future Enhancements

Potential improvements to the processor include:

- Complete instruction-level functional validation.
- Improved branch comparison logic.
- Byte and halfword memory alignment support.
- Expanded constrained-random verification.
- Functional coverage implementation.
- Formal property verification.
- RTL synthesis and timing analysis.
- Static timing analysis (STA).
- Physical design implementation.
- Final GDSII generation.

## Author

**HEMANTH B R**

M.Tech – VLSI Design
hemanthhrh23167@gmail.com
https://www.linkedin.com/in/hemanthbr23167/

Interested in RTL Design, Functional Verification, Processor Architecture, and ASIC Design.

---

*This project is intended for educational and research purposes in digital design, processor architecture, and VLSI implementation.*
