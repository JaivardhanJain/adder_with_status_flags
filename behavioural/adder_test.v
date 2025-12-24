module adder_b_test;
    reg [15:0] X, Y;
    wire [15:0] Z;
    wire S, ZR, C, P, O;

    adder_b DUT (X ,Y, Z, S, ZR, C, P, O);

        initial 
            begin
                $dumpfile("adder_b_test.vcd");
                $dumpvars(0, adder_b_test);

                $monitor($time, " X=%h, Y=%h, Z=%h, S=%b, ZR=%b, C=%b, P=%b, O=%b", X, Y, Z, S, ZR, C, P, O);
                
                //expected results:
                //X = 16'h8fff, Y = 16'h8000, Z = 16'h0fff, S = 0, ZR = 0, C = 1, P = 1, O = 1
                //X = 16'hfffe, Y = 16'h0002, Z = 16'h0000, S = 0, ZR = 1, C = 1, P = 1, O = 0
                //X = 16'hAAAA, Y = 16'h5555, Z = 16'hffff, S = 1, ZR = 0, C = 0, P = 1, O = 0
                #5 X = 16'h8fff; Y = 16'h8000;
                #5 X = 16'hfffe; Y = 16'h0002;
                #5 X = 16'hAAAA; Y = 16'h5555;
                #5 $finish;
            end
endmodule