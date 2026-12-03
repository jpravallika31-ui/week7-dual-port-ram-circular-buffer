# week7-dual-port-ram-circular-buffer
Week 7 HDL project implementing a synchronous 16×8 dual-port RAM with write-enable protection, sequential read/write verification, and waveform analysis using Verilog HDL.
# Week 7: Synchronous 16×8 Dual-Port RAM & Circular Buffer

## Project Overview

This project implements a synchronous 16-word × 8-bit Dual-Port RAM using Verilog HDL. It supports separate read and write address ports, synchronous memory operations, and write-enable protection.

## 1. Memory Architecture

- Memory capacity: 16 words
- Word size: 8 bits
- Address width: 4 bits
- Data width: 8 bits
- Write control: `we`
- Clock: Positive edge triggered

## 2. Design Features

### Dual-Port Memory
The memory array is declared as:

`reg [7:0] mem [0:15];`

### Synchronous Write
Data is stored at the selected write address on the positive clock edge when `we = 1`.

### Synchronous Read
Data is retrieved from the selected read address on the positive clock edge.

### Write-Enable Protection
When `we = 0`, the memory contents remain unchanged.

## 3. Testbench Verification

The testbench verifies:

- Sequential writing to all 16 memory locations
- Sequential reading from
