<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This project implements an 8-bit Pulse Width Modulation (PWM) generator. An internal 8-bit free-running counter increments on every rising edge of the system clock (`clk`), cycling from `0` to `255`.

On each clock cycle, the counter value is compared against the 8-bit duty cycle value set on the input pins (`ui_in[7:0]`). The PWM output on `uo_out[0]` stays high while the counter is less than `ui_in`, and goes low for the remainder of the 256-cycle period. When `ui_in` is set to `0`, the output remains constantly low (0% duty cycle); when `ui_in` is set to `255` (`0xFF`), the output remains constantly high (100% duty cycle).

## How to test

1. Apply a clock signal to `clk` and assert `rst_n` low for a few clock cycles to reset the internal counter, then set `rst_n` high.
2. Set the desired 8-bit duty cycle on `ui_in[7:0]` (for example, `128` or `0x80` for a 50% duty cycle, `64` for 25%, or `192` for 75%).
3. Observe the generated PWM waveform on `uo_out[0]` using an oscilloscope, logic analyzer, or an LED. Changing `ui_in[7:0]` dynamically adjusts the pulse width.

## External hardware

No external hardware is strictly required. Optionally, an LED with a current-limiting resistor (or an oscilloscope/logic analyzer) can be connected to `uo_out[0]` to observe the PWM output and brightness changes.
