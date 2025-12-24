module b_4_bit_adder(S, Cout, A, B, Cin);
    input [3:0] A, B;
    input Cin;
    output [3:0] S;
    output Cout;

    assign {Cout, S} = A + B + Cin;
endmodule