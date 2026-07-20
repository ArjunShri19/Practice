`timescale 1ns / 1ps

module MUX_41_tb();
    wire a, b, c, d, s0, s1, y;
    MUX_4to1 DUT(a, b, c, d, s0, s1, y);
    Test3 T3(a, b, c, d, s0, s1, y);
endmodule

module Test3(a, b, c, d, s0, s1, y);
    input y;
    output reg a, b, c, d, s0, s1;
    integer i;
    initial
        begin
            $monitor($time," a = %b, b = %b, c = %b, d = %b, s0 = %b, s1 = %b, y = %b", a, b, c, d, s0, s1, y);
            for(i=0; i<64; i=i+1)
                begin
                    {a, b, c, d, s0, s1} = i;
                #10;
                end
            $finish;
        end
endmodule