# UART Communication System in Verilog

![Status](https://img.shields.io/badge/Status-Verified%20%26%20Stable-brightgreen)
![Language](https://img.shields.io/badge/Language-Verilog-blue)
![Simulation](https://img.shields.io/badge/Simulation-Testbench%20Verified-success)
![Maintained](https://img.shields.io/badge/Maintained-Yes-brightgreen)

---

## 📌 Overview
This repository presents a **fully functional UART (Universal Asynchronous Receiver/Transmitter) communication system** implemented in Verilog.  
The design includes baud rate generation, transmitter and receiver modules, and a complete top-level integration with a system-level testbench.

The project has been **functionally verified through simulation** and confirmed to be **stable and bug-free**.

---

## ✨ Key Features
- ✔️ UART Transmitter and Receiver implementation  
- ✔️ Configurable baud rate generation  
- ✔️ Asynchronous serial communication  
- ✔️ Modular and reusable RTL architecture  
- ✔️ Synthesizable and simulation-verified design  
- ✔️ System-level testbench included  

---

## 🧩 Project Structure

```
uart/
│
├── uart_baud.v        # Baud rate generator
├── uart_transmitter.v # UART TX module
├── uart_receiver.v    # UART RX module
├── uart_top.v         # Top-level UART integration
└── uart_top_tb.v      # System-level testbench
```

---

## ⚙️ Architecture Overview

The UART system operates as follows:

1. **Baud Rate Generation**  
   `uart_baud.v` generates timing ticks required for serial communication.

2. **Transmission**  
   `uart_transmitter.v` converts parallel data into serial format and transmits via TX line.

3. **Reception**  
   `uart_receiver.v` samples incoming serial data and reconstructs parallel output.

4. **System Integration**  
   `uart_top.v` connects TX, RX, and baud generator into a complete UART system.

---

## 🧪 Verification & Testing

The design has been validated using:

- ✔️ System-level testbench (`uart_top_tb.v`)
- ✔️ Functional simulation
- ✔️ Start/stop bit validation
- ✔️ Baud timing accuracy checks

---

## ▶️ Running the Simulation

### Using ModelSim / QuestaSim
```bash
vlog uart_*.v
vsim uart_top_tb
run -all
```

### Using Icarus Verilog
```bash
iverilog -o uart_tb uart_*.v
vvp uart_tb
```

---

## 📊 UART Protocol Characteristics

- Asynchronous communication  
- Start and stop bit framing  
- Configurable baud rate  
- Serial-to-parallel and parallel-to-serial conversion  

---

## 🔧 Future Enhancements

Potential improvements include:

- Parity bit support (even/odd)
- Configurable data length (5–8 bits)
- FIFO buffering for high-speed systems
- Hardware validation on FPGA
- Interrupt-driven UART controller

---

## 🎯 Applications

- Microcontroller communication  
- FPGA-to-PC serial interface  
- Debugging and logging systems  
- Embedded system data transfer  

---

## 👤 Author

**Krish Prasad**  
Electronics & Communication Engineering  
Digital Design | RTL | FPGA Enthusiast  

---

## 📜 Usage

This project is shared for **educational and demonstration purposes**.  
You are welcome to study and reference the design for learning and academic work.

---

## ⭐ Support

If you find this project useful, consider giving it a ⭐ on GitHub.
