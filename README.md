# Tiny Tapeout IHP counter lab

A one-tile 8-bit synchronous counter using the [IHP template](https://github.com/TinyTapeout/ttihp-verilog-template) at 3b87b05. See [pin behavior](docs/info.md).

## Reproduce locally

Install Icarus Verilog, Yosys with ABC, Python, make and curl. From the repository root run

```sh
python3 -m venv .venv
source .venv/bin/activate
pip install -r test/requirements.txt
(cd test && make)
sh map.sh
sh check-gates.sh
```

Inspect test/tb.fst after each simulation. Both tests check 262 cycles including 15 → hold → hold → 16 and 255 → 0. In build/mapped.v find count[0] at a Q pin. Follow its D net back into the logic. The active-low asynchronous reset pin is tied high because our reset is synchronous. The local mapping uses IHP typical 1.20 V at 25 °C and may differ from the full flow.

## Follow a bit through layout

Open Actions and select gds. The workflow uses Tiny Tapeout ttihp27a and LibreLane. Look for these milestones in the logs and artifacts.

1. Synthesis maps the increment and enable logic into gates. Compare the sequential count and area against build/log.
2. Floorplanning fixes the tile boundary, pin positions and standard-cell rows. Power planning adds supply rails and straps.
3. Placement gives the flip-flops and gates coordinates. Find a path from a low counter bit to a higher one through the carry logic.
4. Clock tree synthesis distributes clk to all eight registers. Compare clock arrival times at the launching and capturing flops.
5. Routing creates metal segments and vias. Extraction estimates their resistance and capacitance.
6. Static timing checks the longest setup and shortest hold paths. Read the startpoint, endpoint, corner and slack. A negative slack is a violation. Check for unconstrained paths too.
7. DRC checks geometry. LVS compares extracted connectivity to the circuit. GDS contains the layer shapes. Inspect the layout with KLayout.
8. Check precheck and gl_test separately. The first checks shuttle integration requirements. The second exercises the generated gate netlist. A successful build does not submit the design for fabrication.

## Trace bit zero

In one local Yosys 0.68+post mapping, instance _45_ computes n = ~((enable | Q) & rst_n). Instance _46_ drives D = ~((enable & Q) | n). This simplifies to rst_n & (enable ^ Q). Instance _50_ samples D on clk. Names can change across builds, so start at the Q pin. Try predicting D when reset goes low halfway through a cycle. D becomes zero after the logic settles, but Q remains unchanged until the next rising edge.
