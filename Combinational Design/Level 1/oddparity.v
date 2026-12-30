`timescale 1ns / 1ps

module oddparity(
                    input a,b,c,
                    output p);

    wire a1,a2;
    xor x1(a1,a,b);
    xor x2(a2,c,a1);
    not(p,a2);
    
endmodule
