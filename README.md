# AXI4-Lite 8-Channel PWM Controller (Verilog)

## 📘 Overview
This project implements a simple **AXI4-Lite Slave Peripheral** that controls **8 independent PWM (Pulse Width Modulation) outputs**, each with **8-bit resolution**.  
It also includes a **self-checking Verilog testbench** that performs AXI read/write operations and verifies register functionality.


## ⚙️ Features
✅ 8 independent PWM channels (`pwm[0]` to `pwm[7]`)  
✅ 8-bit resolution for duty cycle (0–255)  
✅ AXI4-Lite register map for easy control  
✅ 1 enable register for channel selection  
✅ Self-checking testbench with waveform generation  
✅ Compatible with **Icarus Verilog** and **GTKWave**  

---

## 🧠 Register Map

| Address | Register Name | Description                   |
|----------|----------------|-------------------------------|
| 0x00     | DUTY_0         | Duty cycle for PWM channel 0  |
| 0x01     | DUTY_1         | Duty cycle for PWM channel 1  |
| 0x02     | DUTY_2         | Duty cycle for PWM channel 2  |
| 0x03     | DUTY_3         | Duty cycle for PWM channel 3  |
| 0x04     | DUTY_4         | Duty cycle for PWM channel 4  |
| 0x05     | DUTY_5         | Duty cycle for PWM channel 5  |
| 0x06     | DUTY_6         | Duty cycle for PWM channel 6  |
| 0x07     | DUTY_7         | Duty cycle for PWM channel 7  |
| 0x08     | ENABLE         | Bitmask to enable channels    |

**Example:**  
To enable PWM0 and PWM1, write `0b00000011` (0x03) to address `0x08`.

---

## 🧩 Project Structure

```

axi_pwm_project/
│
├── src/
│   └── axi_pwm.v          # AXI4-Lite PWM module
│
├── tb/
│   └── axi_pwm_tb.v       # Self-checking testbench
│
├── Makefile               # Build & simulation automation
├── README.md              # Project documentation
└── wave.vcd               # Generated waveform file (after simulation)

````

---

## 🧰 Installation (macOS / Apple Silicon)

Open **Terminal** and run:

```bash
# 1. Install Homebrew if not already installed
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 2. Install required tools
brew install icarus-verilog gtkwave
````

Then open the project folder in **VS Code**:

```
File → Open Folder → axi_pwm_project
```

Recommended VS Code extensions:

* **Verilog-HDL/SystemVerilog** (syntax highlighting)
* **Code Runner** (optional: quick simulation from editor)

---

## ▶️ How to Run

In Terminal, navigate to your project directory:

```bash
cd path/to/axi_pwm_project
```

### 🧪 Run Simulation

```bash
make
```

This will:

1. Compile the Verilog files with Icarus Verilog.
2. Run the testbench.
3. Print results to the console.

**Example Output:**

```
[200] Starting test
OK: ch0 readback = 128
OK: ch1 readback = 64
PWM outputs sample at time 2300: pwm = 00000011
Final pwm sample: pwm = 00000001
[2500] Test finished
```

### 👀 View Waveforms

After running the simulation, open the waveform file:

```bash
make wave
```

Or manually:

```bash
gtkwave wave.vcd &
```

In GTKWave:

1. Expand `axi_pwm_tb → dut`.
2. Add `pwm`, `pwm_counter`, and `duty[x]` to the waveform view.
3. Zoom in to see duty cycle patterns.


## 🧪 Testbench Summary

The testbench:

* Generates a 100 MHz clock and reset.
* Performs `axi_write` and `axi_read` operations.
* Checks that written values match readback values.
* Enables PWM channels and observes outputs.
* Dumps waveform to `wave.vcd`.

You can extend it to measure actual PWM duty ratios or test multiple channels.

---

## 🧹 Cleaning Up

To remove generated files:

```bash
make clean
```

---

## 🧑‍💻 Author

**Refat Bhuiyan**
📧 [refatbubt@gmail.com](mailto:refatbubt@gmail.com)
💻 Developed using **VS Code**, **Icarus Verilog**, and **GTKWave** on **macOS (Apple M4)**.

---

### 🏁 License

This project is open-source and free to use for educational and learning purposes.

