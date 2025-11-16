# Blinky

A simple LED blinking project for the Alhambra II FPGA board (iCE40 HX8K).

## Description

This project demonstrates basic LED control on the Alhambra II board. All 8 LEDs blink at different rates using a 24-bit counter driven by the 12 MHz clock.

## Hardware

- Board: Alhambra II
- FPGA: iCE40 HX8K (TQ144 package)
- Clock: 12 MHz

## Requirements

- [Yosys](https://yosyshq.net/yosys/) - Synthesis
- [nextpnr](https://github.com/YosysHQ/nextpnr) - Place and route
- [IceStorm](https://github.com/YosysHQ/icestorm) - Bitstream tools (icepack, iceprog)

## Building

Synthesize and build the bitstream:

```bash
make
```

## Programming

Upload the bitstream to the FPGA:

```bash
make prog
```

## Cleaning

Remove build artifacts:

```bash
make clean
```

## Files

- [blinky.v](blinky.v) - Verilog source code
- [alhambra.pcf](alhambra.pcf) - Pin constraints
- [Makefile](Makefile) - Build configuration
