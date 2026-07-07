`timescale 1ns / 1ps

module XOR_Gate(c,a,b);
       input a,b;
       output c;
       
       xor x1(c,a,b);      
endmodule
