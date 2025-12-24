16-bit Adder Design in Verilog with Hierarchical Refinement

This repository contains a 16-bit adder implemented in Verilog across five progressively refined design versions, demonstrating a systematic transition from behavioral modeling to a fully structural, optimized hardware design. Each version maintains functional equivalence while reducing abstraction through hierarchical decomposition.

Design Versions:

1. Fully Behavioral 16-bit Adder
The adder is implemented entirely using behavioral Verilog constructs, focusing on functionality without explicit hardware structure.

2. Structural 16-bit Adder Using Behavioral 4-bit Adders
The 16-bit adder is constructed structurally from four 4-bit adders. Each 4-bit adder is described behaviorally, introducing hierarchy while retaining abstraction at the sub-module level.

3. Structural 16-bit Adder Using Structural 4-bit Adders
The 4-bit adders are implemented structurally using four full adders, which are still described behaviorally. This version further refines the hierarchy toward gate-level representation.

4. Fully Structural Ripple-Carry Adder
The full adders are also implemented structurally, resulting in a completely structural 16-bit ripple-carry adder with explicit hardware interconnections at every level.

5. Structural 16-bit Adder Using Carry Lookahead Adders
The ripple-carry 4-bit adders are replaced with structural 4-bit carry lookahead adders, improving performance while maintaining a fully structural design.

Verification and Simulation

Each version is verified using a dedicated testbench, simulated with Icarus Verilog (iverilog) and visualized using GTKWave. Timing waveforms are included, assuming zero propagation delay, to validate functional correctness across all designs.

Status Flags

The adder provides five status flags for result analysis:

Carry (C): Indicates the presence of a carry-out (1 = carry, 0 = no carry)

Sign (S): Indicates the sign of the sum (0 = positive, 1 = negative)

Zero (Z): Indicates whether the sum is zero (1 = zero result, 0 = non-zero)

Parity (P): Indicates parity of the sum (1 = even number of 1s, 0 = odd)

Overflow (V): Indicates signed overflow (1 = overflow, 0 = no overflow), occurring when adding two numbers of the same sign produces a result with the opposite sign