`timescale 1ns / 1ps
module Priority_Encoder_tb();
    wire [3:0] i;
    wire [1:0] s;
    Priority_Encoder DUT(s, i);
    Testes T(s, i);
endmodule

module Testes(s, i);
    input [1:0] s;
    output reg [3:0] i;
    initial 
        begin
            $monitor($time," : i = %b, s = %b", i, s);
            i = 4'b0001;
            #10 i = 4'b0010;
            #10 i = 4'b0100;
            #10 i = 4'b1000;
            #10 i = 4'b0101;
            #10 i = 4'b1001;
            #10 i = 4'b0111;
            #10 i = 4'b0110;
            #10 i = 4'b1101;
            #10 $finish;
        end
endmodule