<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

The Ring Oscillator (Ring_Oscillator_NOT) is a digital oscillator circuit that generates a periodic clock signal at its output (RO_out). The oscillation frequency depends on the number of stages in the ring (N parameter), as well as the propagation delay of the logic gates and interconnects in the target semiconductor technology.

The Ring Oscillator has a single control input, en (enable). When en is asserted, the oscillation starts and the output produces a clock signal. When en is deasserted, the oscillation stops.

## How to test

To test the circuit:

Connect the enable input (en) to a switch or another control signal.
Connect the oscillator output (RO_out) to an oscilloscope or frequency counter.
Assert en to start the oscillation and observe the generated clock signal at the output.
Deassert en to stop the oscillation.

The measured oscillation frequency can be used to characterize the delay of the fabrication process, operating voltage, and temperature conditions.

## External hardware

Switch to control the enable port (en) and an oscilloscope at the output RO_out;
