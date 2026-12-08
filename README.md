# Automated Bus Station Announcement and Display System

ABSADS was a two-person project for ECE 241 Digital Systems at the University of Toronto in Fall 2023. The surviving Verilog implements route control and a 160 × 120 pixel display interface for the next station. It generates pixel coordinates, color, and a draw-enable signal for a VGA adapter.

## Repository contents

| Path | Contents |
| --- | --- |
| `project.v` | Main HDL with top module `part2`, route and door state machines, and pixel rendering |
| `w.do` | ModelSim stimulus for the display module |
| `wave.do` | ModelSim stimulus for the top-level design |
| `a.do` | Historical clock-divider stimulus |
| `tools/tran.cpp` | C++ utility that converts text to seven bitmap rows and hexadecimal values |
| `docs/Screenshot.png` | File listing with December 2023 modification dates |

## Simulation

Open ModelSim and set its working directory to this project folder. Run the display module and top-level simulations separately.

```tcl
do w.do
do wave.do
```

Both scripts ran in ModelSim 10.5b. A separate check exercised starting the route, advancing one stop, and withdrawing that step. The stop index changed from 0 to 1 and back to 0, and the pixel interface produced writes. The top-level simulation reports three unconnected outputs on `Audioout`. The clock-divider script stops when it tries to drive a `Reset` signal that is absent from the current module.

## Hardware and demo

The school lab hosted the final demonstration and most hardware testing. The team implemented the LCD in the lab. A teammate was responsible for microphone and speaker integration. The corresponding LCD and audio files are unavailable in the surviving materials, and keyboard integration remains unconfirmed. The surviving HDL has been checked in simulation. A fresh Quartus build for the DE1-SoC remains unverified.

The local `archive/` folder contains the original project proposal, architecture drawings, presentation notes, draft HDL, and references for the DE1-SoC board wiring. The proposal documents the original design and the team's planned responsibilities.

## Project dates

The directory screenshot records modification dates from December 1–5, 2023 for the source files, simulation scripts, and presentation notes.

![Project file listing showing December 2023 modification dates](docs/Screenshot.png)
