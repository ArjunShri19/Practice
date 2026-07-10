`timescale 1ns / 1ps

module Half_Adder_tb;
        wire w1, w2, w3, w4;
        Half_Adder HA(w1, w2, w3, w4);
        test t1(w1, w2, w3, w4);
endmodule

module test(a,b,c,s);
        input c,s;
        output reg a,b;
        
        initial
            begin
                $monitor( $time," : a = %b, b = %b, c = %b, s = %b", a,b,c,s);
                a = 0; b = 0;
                #10 a = 0; b = 1;
                #10 a = 1; b = 0;
                #10 a = 1; b = 1;
                #10 $finish;
            end
endmodule