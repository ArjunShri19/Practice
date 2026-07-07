`timescale 1ns / 1ps


module XNOR_tb;
        wire w1, w2, w3;
        XNOR_Gate o1(w3, w2, w1);
        Test6 t6(w3, w2, w1);
endmodule

module Test6(z, y, x);
        input z;
        output reg y;
        output reg x;
        initial
            begin
                $monitor( $time," : x = %b, y = %b, z = %b", x,y,z);
                x = 0; y = 0;
                #10 x = 0; y = 1;
                #10 x = 1; y = 0;
                #10 x = 1; y = 1;
                #10 $finish;
            end
endmodule