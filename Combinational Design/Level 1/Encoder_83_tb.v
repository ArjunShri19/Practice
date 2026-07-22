`timescale 1ns / 1ps
module Encoder_83_tb();
    wire [7:0] d;
    wire [2:0] y;
    Encoder_83 e1(d,y);
    Testo Tt(y,d);
endmodule

module Testo(
                input [2:0] y,
                output reg [7:0] d);
    integer i;
    initial
        begin
            $monitor($time," : d = %b, y = %b", d, y);
            d = 8'b00000001; #10;  
            d = 8'b00000010; #10;  
            d = 8'b00000100; #10;  
            d = 8'b00001000; #10;  
            d = 8'b00010000; #10;  
            d = 8'b00100000; #10;  
            d = 8'b01000000; #10;  
            d = 8'b10000000; #10;  
            $finish;
        end
endmodule