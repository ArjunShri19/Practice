`timescale 1ns / 1ps

module AND3_tb;
        wire w4,w3,w2,w1;
        AND3_Gate a1(w4,w3,w2,w1);
        Test8 t8(w4,w3,w2,w1);
endmodule
        
module Test8(z,y,x,w);        
        input z;
        output reg y,x,w;       
        initial
            begin
                $monitor($time,": w = %b, x = %b, y = %b, z = %b", w,x,y,z);
                w = 0; x = 0; y = 0;
                #10 w = 0; x = 0; y = 1;
                #10 w = 0; x = 1; y = 0;
                #10 w = 0; x = 1; y = 1;
                #10 w = 1; x = 0; y = 0;
                #10 w = 1; x = 0; y = 1;
                #10 w = 1; x = 1; y = 0;
                #10 w = 1; x = 1; y = 1;
                #10 $finish;
            end
endmodule
