# SystemVerilog Test Project

A simple SystemVerilog project demonstrating an 8-bit counter with testbench.

## Project Structure

```
sv_test/
├── rtl/           # RTL design files
│   └── counter.sv # 8-bit up counter module
├── tb/            # Testbench files
│   └── counter_tb.sv # Counter testbench
├── sim/           # Simulation scripts
│   └── run_sim.sh # Icarus Verilog simulation script
└── docs/          # Documentation
```

## Design Description

### Counter Module (rtl/counter.sv)

An 8-bit synchronous up counter with the following features:
- Parameterized width (default: 8 bits)
- Active-low asynchronous reset
- Enable control signal
- Synchronous counting on clock rising edge

**Ports:**
- `clk`: Clock input
- `rst_n`: Active-low reset
- `enable`: Counter enable signal
- `count`: Counter output value

## Testbench

The testbench (tb/counter_tb.sv) verifies:
- Reset functionality
- Enable/disable control
- Continuous counting operation
- Reset during counting

## Simulation

### Requirements

- Icarus Verilog (iverilog)
- Optional: GTKWave for waveform viewing

### Installation (macOS)

```bash
brew install icarus-verilog
brew install gtkwave  # Optional
```

### Running Simulation

```bash
cd sim
./run_sim.sh
```

### Viewing Waveforms

After simulation, view the waveforms:

```bash
gtkwave counter_tb.vcd
```

## Example Output

```
Time=0 rst_n=0 enable=0 count=xx
Time=20 rst_n=1 enable=0 count=00
Time=30 rst_n=1 enable=1 count=00
...
```

## Future Enhancements

- Add overflow detection
- Implement load capability
- Add down-counting mode
- Parameterize count direction

## Author

Created with Claude Code
