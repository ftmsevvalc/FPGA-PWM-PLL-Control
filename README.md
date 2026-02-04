# FPGA PWM Generator with PLL-Based Control

This repository implements a PWM (Pulse Width Modulation) generator on an FPGA
platform with configurable resolution and frequency.
The PWM characteristics can be adjusted through clock configuration using a PLL,
demonstrating clock management and timing-aware digital design.

## Project Overview
The project focuses on generating a stable PWM signal using a high-frequency
PLL-derived clock. By modifying the PLL configuration and internal counters,
the PWM frequency and duty cycle resolution can be dynamically adjusted.

## System Architecture
- FPGA as the main processing unit
- PLL for clock generation and frequency scaling
- PWM generator module
- Duty cycle control via step-based comparison

## Implementation Details
- Verilog HDL implementation
- PLL-generated clock used as PWM time base
- Parameterizable PWM resolution
- Synchronous counter-based PWM generation
- FPGA-friendly and timing-safe design

## PWM Operation
- PWM period is divided into discrete steps
- Duty cycle is controlled by comparing the step counter with a duty step value
- PWM frequency can be modified by adjusting PLL output frequency
- Duty cycle resolution can be tuned through step count configuration

## Tools & Technologies
- FPGA development board
- Verilog HDL
- PLL / Clock management
- PWM generation techniques

## Purpose
This project was developed for educational and engineering practice purposes
to demonstrate FPGA-based PWM generation and clock-domain awareness.
It is independent of any thesis or confidential research work.

## Key Learning Outcomes
- FPGA-based PWM signal generation
- Practical use of PLLs for clock management
- Timing-aware digital design
- Modular and reusable Verilog IP development

## Notes
The design can be extended for applications such as LED brightness control,
motor control, or power electronics experiments.
