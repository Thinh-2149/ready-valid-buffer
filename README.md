# Ready/Valid Elastic Buffer in SystemVerilog

[Open the interactive lab](https://thinh-2149.github.io/systemverilog-ready-valid-buffer/)

The one-entry register accepts when in_valid and in_ready are high. It releases data when out_valid and out_ready are high. Both transfers may happen on the same edge. A stalled output retains its valid byte.

## Block diagram

```mermaid
flowchart LR
  A["Source data and valid"] --> B["One-entry register"]
  B --> C["Sink data and valid"]
  D["Sink ready"] --> E["Input ready logic"]
  B --> E
  E --> B
```

## Signals

| Signal | Direction | Bits | Behavior |
| --- | --- | --- | --- |
| `clk` | In | 1 | Samples transfer signals on the rising edge. |
| `reset` | In | 1 | Synchronous active-high reset. Empties the buffer and clears the stored byte. |
| `in_valid` | In | 1 | The source has a byte to send. |
| `in_data` | In | 8 | Byte offered by the source. |
| `in_ready` | Out | 1 | High when the register is empty or the sink can accept the current byte. |
| `out_ready` | In | 1 | The sink can accept a byte on this edge. |
| `out_valid` | Out | 1 | A stored byte is available to the sink. |
| `out_data` | Out | 8 | Stored byte. Meaningful for a transfer when out_valid is high. |

## Try the lab

1. Choose **Try backpressure**. Byte `42` stays in the buffer while the sink stalls.
2. Choose **Try simultaneous transfer**. On the second edge, the sink receives `42` and the register accepts `99`.
3. Choose **Reset**. The buffer returns to the empty state and the edge history clears.

The controls run a browser model. Open **Inspect recorded RTL samples** to see selected rows captured by Icarus Verilog.

## Reproduce

Run from this project directory with Icarus Verilog, Yosys, and Node.js installed. The self-checking testbench uses 70 input and expected-output cases.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
node build.cjs
```

Open `dist/index.html` to see the lab with recorded samples. For the standalone model, open `lab.html` directly. The `verification` artifact includes `trace.vcd`, `trace.tsv`, `vectors.hex`, and `synthesis.txt`. [View the verification run](https://github.com/Thinh-2149/systemverilog-ready-valid-buffer/actions/runs/46258970023).
