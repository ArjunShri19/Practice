`timescale 1ns / 1ps

module MUX_21_tb();
    wire a, b, s, y;
    MUX_2To1 DUT(a, b, s, y);
    Test2 T2(a, b, s, y);
endmodule

module Test2(a ,b , s, y);
    input y;
    output reg a, b, s;
    initial
        begin
            $monitor($time," : a = %b, b = %b, s = %b, y = %b", a, b, s, y);
            a = 0; b = 0; s = 0;
            #10 a = 1; b = 0; s = 0;
            #10 a = 0; b = 1; s = 0;
            #10 a = 1; b = 1; s = 0;
            #10 a = 0; b = 0; s = 1;
            #10 a = 1; b = 0; s = 1;
            #10 a = 0; b = 1; s = 1;
            #10 a = 1; b = 1; s = 1;
            #10 $finish;
            
        end
endmodule