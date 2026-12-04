import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles

@cocotb.test()
async def test_pwm(dut):
    dut._log.info("Iniciando prueba de PWM")

    # Configurar reloj de 10 MHz (periodo de 100 ns)
    clock = Clock(dut.clk, 100, units="ns")
    cocotb.start_soon(clock.start())

    # Reset inicial
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 5)
    dut.rst_n.value = 1

    # Prueba al 50% (ui_in = 128)
    dut.ui_in.value = 128
    await ClockCycles(dut.clk, 1)  # Esperar 1 ciclo a que actualice la salida

    high_count = 0
    for _ in range(256):
        await ClockCycles(dut.clk, 1)
        if int(dut.uo_out.value) & 1:  # Revisa solo el bit 0 (uo_out[0])
            high_count += 1

    dut._log.info(f"Ciclos en alto: {high_count} de 256")
    assert high_count == 128, f"Se esperaban 128 ciclos en alto, pero hubo {high_count}"
