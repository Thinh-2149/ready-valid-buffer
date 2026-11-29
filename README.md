# Ready/Valid Elastic Buffer in SystemVerilog

[Open the interactive lab](https://thinh-2149.github.io/systemverilog-ready-valid-buffer/)

The one-entry register accepts when in_valid and in_ready are high. It releases data when out_valid and out_ready are high. Both transfers may happen on the same edge. A stalled output retains its valid byte.

## Reproduce

Run from this project directory. Fixtures contain 70 input and expected-output cases.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
```

The testbench produces trace.vcd and trace.tsv. Run the simulator first, then run `node build.cjs` and open `dist/index.html` to view the lab with its recorded RTL samples. Opening `lab.html` directly enables the browser model for local use.
