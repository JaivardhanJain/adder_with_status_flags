module s_16_bit_adder(X, Y, Z, sign, zero, carry, parity, overflow);
    input [15:0] X, Y;
    output [15:0] Z;
    output sign, zero, carry, parity, overflow;
    //the 0th wire is always 0 (Cin to first adder is always 0), so it is implied and not needed.
    wire [3:1] C;

    assign sign = Z[15];
    assign zero = ~|Z;
    assign parity = ~^Z;
    assign overflow = (X[15] & Y[15] & ~Z[15] | ~X[15] & ~Y[15] & Z[15]);

    //sum is first 4 bits, Cout is the wire entering the next adder, first 4 bits of both inputs, 0 is the first Cin
    s_4_bit_adder adder0 (Z[3:0], C[1], X[3:0], Y[3:0], 1'b0);
    //sum is the next 4 bits of Z. Cout is the wire entering the next adder, next 4 bits of both inputs, the Cin is the Cout of the previous adder.
    s_4_bit_adder adder1 (Z[7:4], C[2], X[7:4], Y[7:4], C[1]);
    s_4_bit_adder adder2 (Z[11:8], C[3], X[11:8], Y[11:8], C[2]);
    s_4_bit_adder adder3 (Z[15:12], carry, X[15:12], Y[15:12], C[3]);
endmodule