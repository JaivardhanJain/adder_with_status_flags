module s_16_bit_adder_test;
    reg [15:0] X, Y;
    wire [15:0] Z;
    wire S, ZR, C, P, O;

    s_16_bit_adder DUT (X, Y, Z, S, ZR, C, P, O);

    initial 
        begin
            $dumpfile("s_16_bit_adder_test.vcd");
            $dumpvars(0, s_16_bit_adder_test);

            $monitor($time, " X=%h, Y=%h, Z=%h, S=%b, ZR=%b, C=%b, P=%b, O=%b", X, Y, Z, S, ZR, C, P, O);
            
            #5 X = 16'h8fff; Y = 16'h8000;
            #5 X = 16'hfffe; Y = 16'h0002;
            #5 X = 16'hAAAA; Y = 16'h5555;
            #5 $finish;
        end
endmodule