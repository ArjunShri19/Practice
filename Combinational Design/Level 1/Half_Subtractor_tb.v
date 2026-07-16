`timescale 1ns / 1ps

module Half_Subtractor_tb();
    wire a, b, diff, borrow;
    Half_Subtractor DUT(a, b, diff, borrow);
    Test1 T1(a, b, diff, borrow);
endmodule

module Test1(a, b, diff, borrow);
    input diff, borrow;
    output reg a, b;
    initial
        begin
            $monitor($time," : a = %b, b = %b, difference = %b, borrow = %b", a, b, diff, borrow);
            a = 0; b = 0;
            #10 a = 0; b = 1;
            #10 a = 1; b = 0;
            #10 a = 1; b = 1;
            #10 $finish;
        end
endmodule