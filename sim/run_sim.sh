#!/bin/bash
# Simulation script for counter testbench using Icarus Verilog

# Compile the design
iverilog -g2012 -o counter_sim ../rtl/counter.sv ../tb/counter_tb.sv

# Run the simulation
vvp counter_sim

# View waveforms (optional - requires GTKWave)
# gtkwave counter_tb.vcd
