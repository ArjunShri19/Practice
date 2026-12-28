`timescale 1ns / 1ps

module Decoder_2to4_tb(
                        input [3:0] y,
                        output reg e,
                        output reg [1:0] a);
    reg [3:0] i;
    Decoder_2to4 d1(a,e,y);
    
    initial
        begin
            $monitor($time, " a = %b, e = %b, y = %b",a,e,y);
            for(i=0; i<8; i=i+1) 
                begin
                    {e, a} = i;
                    #10;
                end
        end
endmodule
