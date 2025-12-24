module s_full_adder(S, Cout, A, B, Cin);
    input A, B, Cin;
    output S, Cout;
    wire t0, t1, t2;

    xor G0 (t0, A, B);
    and G1 (t1, A, B);
    xor G2 (S, t0, Cin);
    and G3 (t2, Cin, t0);
    xor G4 (Cout, t1, t2);
endmodule