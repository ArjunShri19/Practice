`timescale 1ns / 1ps

module Parity_Gen_tb();
    reg a,b,c;
    wire p;
    integer i;
    Parity_Gen_3bit o1(a,b,c,p);    
    
    initial
        begin
            $monitor($time,"a = %b, b = %b, c = %b, p = %b",a,b,c,p);
            for(i=0; i<8; i=i+1)
                begin
                {a,b,c} = i;
                #10;
                end
            $finish;
        end
        
endmodule
