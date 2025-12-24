module s_4_bit (S, Cout, A, B, Cin);
    input [3:0] A, B;
    input Cin;
    output [3:0] S;
    output Cout;
    wire [3:1] C;

    full_adder_b full_adder0 (S[0], C[1], A[0], B[0], Cin);
    full_adder_b full_adder1 (S[1], C[2], A[1], B[1], C[1]);
    full_adder_b full_adder2 (S[2], C[3], A[2], B[2], C[2]);
    full_adder_b full_adder3 (S[3], Cout, A[3], B[3], C[3]);
endmodule