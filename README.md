# Traffic-Light-Controller-Verilog
RTL design and verification of a traffic light controller using Verilog HDL and a finite state machine.
# Traffic Light Controller using Verilog HDL

## Project Overview
A synchronous traffic light controller implemented
using a Moore Finite State Machine (FSM) and a counter.

## Features
- Three states: RED, GREEN and YELLOW
- Clock-based state transitions
- Synchronous reset
- Configurable clock cycles per second
- One active light at a time

## Tools Used
- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave

## Project Files
- traffic_light.v : RTL design
- traffic_light_tb.v : Testbench
- waveform.png : Simulation waveform

## State Sequence
RED -> GREEN -> YELLOW -> RED

## Verification
The testbench applies clock and reset signals.
The waveform is used to inspect state transitions
and the red, green and yellow outputs.

## Learning Outcomes
- FSM design
- Counters and timing
- RTL coding
- Testbench development
- Waveform analysis
## Simulation Output

## Simulation Output

The following waveform shows the traffic light controller simulation, including the clock, reset, state transitions, and red, green, and yellow outputs.

![Traffic Light Simulation Waveform](Screenshot%202026-12-26%20212449.png)
