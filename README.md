# 4-bit PIPO / PISO Shift Register (Verilog HDL)

A synthesizable **4-bit Shift Register** supporting both **Parallel-In/Parallel-Out (PIPO)** load and **Parallel-In/Serial-Out (PISO)** logical right-shift modes, complete with a self-contained Verilog testbench and GTKWave VCD waveform output.

> **Course Context:** Digital Design and Computer Organization (DDCO) Mini Project — Semester 3

## Module Interface (`shift_reg_4bit`)

| Port | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `clk` | `input` | 1 | Positive-edge triggered clock |
| `rst_n` | `input` | 1 | Asynchronous active-low reset (`Q <= 4'b0000`) |
| `mode` | `input` | 1 | `1'b1` = Parallel Load (PIPO), `1'b0` = Shift Right (PISO) |
| `par_in` | `input` | 4 | 4-bit parallel data input |
| `par_out` | `output` | 4 | Current 4-bit register state (`Q`) |
| `ser_out` | `output` | 1 | Serial output bit (`Q[0]`) |

## Functional Behavior

| `rst_n` | `mode` | Operation | Next State (`Q`) |
| :---: | :---: | :--- | :--- |
| `0` | `x` | Async Reset | `4'b0000` |
| `1` | `1` | PIPO Parallel Load | `par_in` |
| `1` | `0` | PISO Logical Shift Right | `{1'b0, Q[3:1]}` |

## Project Structure

```text
.
├── shift_reg_4bit.v                                               # RTL design
├── shift_reg_4bit_tb.v                                            # Simulation testbench
├── Screenshot (145).png                                           # Simulation output
├── Screenshot (147).png                                           # Waveform output
├── MiniProjRep_Bhuvan_Tanmay_Tejas__Section_B_SRN(808,849,108).docx
├── MiniProjRep_Bhuvan_Tanmay_Tejas__Section_B_SRN(808,849,108).pdf
├── LICENSE
└── README.md
```

*(Byte-identical duplicate screenshots `Screenshot (146).png` and `Screenshot (148).png` are excluded via `.gitignore`.)*

## Simulation (Icarus Verilog + GTKWave)

```bash
iverilog -o shift_reg.vvp shift_reg_4bit.v shift_reg_4bit_tb.v
vvp shift_reg.vvp
gtkwave shift_reg.vcd
```

## Testbench Sequence

1. Assert active-low reset (`rst_n = 0`) → `par_out = 0000`
2. Load `1011` in PIPO mode (`mode = 1`)
3. Shift right 4 cycles in PISO mode (`mode = 0`) → serial sequence `1 → 1 → 0 → 1`
4. Load `0101` in PIPO mode (`mode = 1`)
5. Shift right 4 cycles in PISO mode (`mode = 0`)

## License

MIT License — see [LICENSE](LICENSE).
