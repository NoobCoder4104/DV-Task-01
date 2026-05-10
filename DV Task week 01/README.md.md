# DV Ramp-Up: Week 1 - ALU & SPI Protocol Verification

This repository contains the design and verification environment for a basic 8-bit ALU and an SPI Master Controller. This project follows a structured 6-day "Ramp-Up" curriculum focusing on RTL design, SystemVerilog testbenches, and data-driven verification using JSON.

## 📂 Project Structure
Based on the industry-standard layout:
- **rtl/**: SystemVerilog source code for the ALU and SPI Master.
- **tb/**: Testbenches and stimulus generation logic.
- **testcases/**: JSON files defining stimulus and expected outcomes.
- **outputs/**: Documentation reports for each stage of the design cycle.
- **logs/**: Simulation results and issue tracking.

## 🚀 Key Features
### 1. 8-Bit ALU
- **Operations**: Arithmetic (ADD, SUB) and Logical (AND, OR, XOR).
- **Verification**: Handled edge cases including overflow and division-by-zero.

### 2. SPI Master Controller (Mode 0)
- **Protocol**: Synchronous serial communication (CPOL=0, CPHA=0).
- **FSM-Driven**: Implements a robust State Machine (IDLE, LOAD, TRANSFER, DONE).
- **Data Width**: Configurable 8-bit MSB-first transfer.

## 📊 Verification Lifecycle (Day 1-6)
I followed a documented flow to ensure design quality:
* **Day 1-2**: Design Specification and Signal Mapping (`outputs/day2_signals.json`).
* **Day 3-4**: Logic implementation and Protocol definition.
* **Day 5**: Formal Test Planning (`testcases/protocol_tests.json`).
* **Day 6**: Simulation, Debugging, and Result Logging.

## 🛠️ How to Run
1. Clone the repository: `git clone <your-repo-url>`
2. Open in VS Code.
3. Load `rtl/spi.sv` and `tb/protocol_tb.sv` into your preferred SystemVerilog simulator (e.g., Vivado, Questasim, or EDA Playground).
4. View results in the terminal or generate a `.vcd` file for waveform analysis.

## 📝 Future Work
- [ ] Automate JSON-to-Testbench stimulus loading using Python.
- [ ] Implement SPI Slave for full loopback verification.
- [ ] Add support for multiple SPI Modes (1, 2, and 3).