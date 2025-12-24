module adder_b(X, Y, Z, sign, zero, carry, parity, overflow);
    input [15:0] X, Y;
    output [15:0] Z;
    output sign, zero, carry, parity, overflow;

    //concatenating to make carry the msb in the 17-bit output with 2 16-bit input additions.
    assign {carry, Z} = X + Y;

    //the sign will be dependent on the msb of the sum in two's complement.
    assign sign = Z[15];

    //zero is high if no 1s.
    //reducing Z with NOR, if true (at least one 1) |Z is high, which is flipped to low => non-zero.
    //if false, (no 1s) |Z is low, which is flipped to high => zero.
    assign zero = ~|Z;

    //parity is high when even 1s and low when odd 1s (XNOR).
    assign parity = ~^Z;

    //overflow if both inputs are negative and +ve sum or both inputs are +ve and -ve sum
    assign overflow = (X[15] & Y[15] & ~Z[15] | ~X[15] & ~Y[15] & Z[15]);
endmodule