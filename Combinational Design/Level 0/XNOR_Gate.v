`timescale 1ns / 1ps

module XNOR_Gate(c,a,b);
       input a,b;
       output c;
       
       xnor x1(c,a,b);      
endmodule
