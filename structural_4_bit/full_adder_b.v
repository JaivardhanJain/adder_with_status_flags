module full_adder_b(S, Cout, A, B, Cin);
    input A, B, Cin;
    output S, Cout;

    assign {Cout, S} = A + B + Cin;
endmodule