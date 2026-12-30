`timescale 1ns / 1ps
module Decoder_3to8_tb;
    reg e;
    reg [2:0] a;
    wire [7:0] y;
    integer i;

    Decoder_3to8 D1(a, e, y);

    initial begin
        $monitor($time, " : e = %b, a = %b, y = %b", e, a, y);
        for(i=0; i<16; i=i+1) begin
            {e, a} = i;
            #10;
        end
        $finish;
    end
endmodule