# 🏠 Smart Home Automation Controller on FPGA

A parameterized FPGA-based Smart Home Automation System developed using **Verilog HDL**. The project integrates intelligent lighting control, temperature-based fan automation, intrusion detection, scene management, and energy-saving features through a Finite State Machine (FSM) architecture.

---

## 📖 Overview

The Smart Home Automation Controller continuously monitors environmental conditions using multiple sensors and automatically controls household appliances. The system is designed with a modular RTL architecture, making it suitable for FPGA implementation and scalable for future enhancements.

### Key Features

* Motion-Based Automatic Lighting
* Temperature-Controlled Fan Operation
* Door Intrusion Detection and Alarm System
* Multiple Scene Selection Modes
* Energy Saving Mode
* FSM-Based Control Logic
* PWM-Based Output Control
* Modular RTL Design
* Comprehensive Verification Environment
* GTKWave Timing Analysis

---

## 🛠 Technology Stack

### Hardware Description Language

* Verilog HDL

### Simulation & Verification

* Icarus Verilog
* GTKWave

### Design Methodology

* RTL Design
* Finite State Machine (FSM)
* Digital Logic Design
* FPGA-Oriented Development

---

## 📂 Project Structure

Smart-Home-Automation-FPGA/

├── constraints/

│   └── top.xdc

├── docs/

│   ├── Architecture.md

│   ├── FSM_Design.md

│   └── Project_Overview.md

├── images/

│   ├── architecture_diagram.png

│   ├── block_diagram.png

│   ├── fsm_diagram.png

│   ├── output_results.png

│   └── project_workflow.png

├── reports/

│   ├── design_summary.md

│   ├── project_statistics.md

│   └── verification_report.md

├── rtl/

│   ├── pwm_generator.v

│   ├── scene_controller.v

│   ├── security_controller.v

│   ├── sensor_interface.v

│   ├── smart_home_controller.v

│   ├── timer.v

│   └── top.v

├── simulation/

│   ├── compile_commands.txt

│   ├── simulation_log.txt

│   └── verification_results.txt

├── tb/

│   ├── smart_home_tb.v

│   └── test_cases.txt

├── waveforms/

│   ├── auto_fan.png

│   ├── auto_light.png

│   ├── energy_save.png

│   ├── scene_modes.png

│   ├── security_alarm.png

│   └── system_verification.png

├── LICENSE

├── README.md

├── requirements.txt

└── .gitignore

---

# 🏗 Architecture Diagram

![Architecture Diagram](images/architecture_diagram.png)

---

# 🔧 RTL Block Diagram

![Block Diagram](images/block_diagram.png)

---

# 🔄 FSM Diagram

![FSM Diagram](images/fsm_diagram.png)

### FSM States

| State       | Description                |
| ----------- | -------------------------- |
| IDLE        | System Monitoring State    |
| AUTO_LIGHT  | Automatic Lighting Control |
| AUTO_FAN    | Automatic Fan Control      |
| SCENE_MODE  | User Scene Selection       |
| ENERGY_SAVE | Power Saving Operation     |

---

# ⚙ Project Workflow

![Project Workflow](images/project_workflow.png)

### Workflow

1. Sensor Inputs are monitored continuously.
2. Sensor Interface processes incoming signals.
3. FSM evaluates current conditions.
4. Controllers determine required actions.
5. PWM generators produce output control signals.
6. Appliances are activated accordingly.

---

# 📊 Simulation Results

## Complete Verification Results

![Output Results](images/output_results.png)

---

## System Verification

![System Verification](waveforms/system_verification.png)

Complete system-level verification demonstrating sensor activity, FSM transitions, alarm generation, scene switching, and energy management.

---

## Automatic Lighting Control

![Auto Light](waveforms/auto_light.png)

### Condition

* Motion Detected
* Dark Environment

### Action

* Light PWM Enabled

---

## Automatic Fan Control

![Auto Fan](waveforms/auto_fan.png)

### Condition

* High Temperature Detected

### Action

* Fan PWM Enabled

---

## Security Alarm Operation

![Security Alarm](waveforms/security_alarm.png)

### Condition

* Door Opened During Security Monitoring

### Action

* Alarm Triggered

---

## Scene Mode Operation

![Scene Modes](waveforms/scene_modes.png)

### Available Scenes

* Scene 001 – Reading Mode
* Scene 010 – Movie Mode
* Scene 011 – Night Mode

---

## Energy Saving Mode

![Energy Save](waveforms/energy_save.png)

### Condition

* No Motion Detected
* No Temperature Alert
* No Active Scene

### Action

* Energy Saving Mode Activated

---

# ▶ Simulation Steps

### Compile Design

```bash
iverilog -o smart_home_sim rtl/*.v tb/smart_home_tb.v
```

### Run Simulation

```bash
vvp smart_home_sim
```

### Open Waveforms

```bash
gtkwave smart_home.vcd
```

---

# 📈 Verification Summary

| Module             | Status |
| ------------------ | ------ |
| Sensor Interface   | ✅ Pass |
| FSM Controller     | ✅ Pass |
| Auto Lighting      | ✅ Pass |
| Auto Fan Control   | ✅ Pass |
| Security Alarm     | ✅ Pass |
| Scene Controller   | ✅ Pass |
| Energy Save Logic  | ✅ Pass |
| PWM Generator      | ✅ Pass |
| System Integration | ✅ Pass |

---

# 🚀 Future Enhancements

* IoT Connectivity
* Mobile Application Integration
* Wi-Fi Monitoring Dashboard
* Cloud-Based Automation
* Voice Assistant Integration
* AI-Based Occupancy Detection
* Smart Energy Analytics
* Multi-Room Automation

---

# 🎯 Applications

* Smart Homes
* Smart Buildings
* Residential Automation
* Energy Management Systems
* Industrial Monitoring
* Security Systems
* FPGA-Based Embedded Applications

---

# 👩‍💻 Author

**Vaishnava Devi**

---

# 📄 License

This project is licensed under the MIT License.

See the LICENSE file for more details.
