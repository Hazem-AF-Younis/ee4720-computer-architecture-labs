> **Moved:** this course now lives in [uw-platteville-ee-coursework](https://github.com/Hazem-AF-Younis/uw-platteville-ee-coursework/tree/main/digital/ee4720-computer-architecture), with my other UW–Platteville coursework. This repository is archived.

# Computer architecture labs (EE 4720, UW–Platteville, Spring 2019)

Labs and homework from EE 4720 Microcomputer Architecture at the University of Wisconsin–Platteville, taught by Dr. Hynek Boril. The labs were team projects with Joshua Afolabi, Daniel Gnadt and Jason Witt; the homework is my own.

| Folder | What it is |
|---|---|
| [`lab1-mips-sorting/`](lab1-mips-sorting/) | MIPS assembly program, run in the QtSpim simulator, that sorts an array of twelve 32-bit integers in ascending order, asks the user for *n*, prints the sorted array and sums the first *n* odd numbers. Uses assembler directives, pseudo-instructions and several addressing modes. |
| [`lab2-alu/`](lab2-alu/) | An 8-bit ALU in Verilog (add, subtract and logic operations with negative, zero, overflow and carry flags), simulated in Quartus II and run on an Altera DE2 board. The report includes the full Verilog in its appendix. |
| [`lab3-booths-multiplier/`](lab3-booths-multiplier/) | Booth's algorithm in Verilog: a clocked multiplier that takes two 5-bit signed (two's complement) numbers and produces a signed 10-bit product, checked against the four required test cases in Quartus II waveform simulation. |
| [`homework/`](homework/) | Number systems and MIPS (HW 1–2), a 1-to-4 demultiplexer and BCD-to-seven-segment decoder in Verilog (HW 3), an 8-bit serial-in parallel-out shift register in Verilog (HW 4), and Booth multiplication by hand (HW 5). |

These labs led into the course's final project, an 8-bit CPU with microsequencer control: [microsequencer-cpu](https://github.com/Hazem-AF-Younis/microsequencer-cpu).

## Author

Hazem Younis
