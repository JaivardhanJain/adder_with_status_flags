module s_4_bit_cla(S, Cout, A, B, Cin);
    input [3:0] A, B;
    input Cin;
    output [3:0] S;
    output Cout;
    wire p0, g0, p1, g1, p2, g2, p3, g3;
    wire ng0, ng1, ng2, ng3;  // intermediate wires for ~gi
    wire c0, c1, c2, c3;

    //gi and pi generator
    // Propagate: pi = Ai XOR Bi
    xor G0 (p0, A[0], B[0]);
    xor G1 (p1, A[1], B[1]);
    xor G2 (p2, A[2], B[2]);
    xor G3 (p3, A[3], B[3]);
    
    // Generate: gi = Ai AND Bi (using NAND + NOT)
    // First compute ~gi = NAND(Ai, Bi), then invert to get gi
    nand G4 (ng0, A[0], B[0]);
    not G5 (g0, ng0);
    
    nand G6 (ng1, A[1], B[1]);
    not G7 (g1, ng1);
    
    nand G8 (ng2, A[2], B[2]);
    not G9 (g2, ng2);
    
    nand G10 (ng3, A[3], B[3]);
    not G11 (g3, ng3);

    //4-bit lookahead circuit
    // ci+1 = gi | (pi & ci) 
    assign c0 = Cin;
    assign c1 = g0 | (p0 & c0);
    assign c2 = g1 | (p1 & c1);
    assign c3 = g2 | (p2 & c2);
    assign Cout = g3 | (p3 & c3);

    assign S[0] = A[0] ^ B[0] ^ c0;
    assign S[1] = A[1] ^ B[1] ^ c1;
    assign S[2] = A[2] ^ B[2] ^ c2;
    assign S[3] = A[3] ^ B[3] ^ c3;

endmodule