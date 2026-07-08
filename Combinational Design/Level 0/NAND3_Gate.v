`timescale 1ns / 1ps

module NAND3_Gate(d,c,b,a);
       input a,b,c;
       output d;
       
       assign d = ~(a&b&c);      
endmodule
