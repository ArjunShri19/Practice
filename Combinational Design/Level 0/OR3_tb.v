`timescale 1ns / 1ps

module OR3_tb;
        wire w1,w2,w3,w4;
        OR3_Gate o1(w4,w3,w2,w1);
        Test9 t9(w1,w2,w3,w4);
endmodule

module Test9(w,x,y,z);
        input z;
        output reg w,x,y;
        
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