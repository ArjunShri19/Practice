`timescale 1ns / 1ps

module Half_Adder(a,b,c,s);
        input a,b;
        output c,s;
        
        xor(s,a,b);
        and(c,a,b);
endmodule
