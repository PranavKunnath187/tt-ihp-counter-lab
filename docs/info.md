## How it works

Eight flip-flops store an unsigned count. On each rising clock edge, low rst_n clears the register. Otherwise ui_in[0] enables increment modulo 256. The dedicated outputs show the count and all bidirectional drivers stay disabled.

## How to test

Select the design. Use a slow clock such as 2 Hz to watch the outputs. Assert reset low across a rising edge. Release reset and set input 0 high to count. Lower input 0 to pause. Change inputs away from rising edges.
