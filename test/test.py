import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, FallingEdge

@cocotb.test()
async def counter(dut):
    dut.ena.value = 1
    dut.uio_in.value = 0
    dut.ui_in.value = 1
    dut.rst_n.value = 0
    cocotb.start_soon(Clock(dut.clk, 20, unit="ns").start(start_high=False))

    async def check(expected):
        await RisingEdge(dut.clk)
        await FallingEdge(dut.clk)
        assert int(dut.uo_out.value) == expected, f"expected {expected}"
        assert int(dut.uio_oe.value) == int(dut.uio_out.value) == 0

    await check(0)
    dut.rst_n.value = 1
    for i in range(1, 259):
        await check(i % 256)
        if i == 15:
            dut.ui_in.value = 0
            await check(15)
            await check(15)
            dut.ui_in.value = 1
    dut.rst_n.value = 0
    await check(0)
