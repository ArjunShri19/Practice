`timescale 1ns / 1ps
module Priority_Encoder(s, i);
    input[3:0] i;
    output [1:0] s;
    wire x,y;
    
    not n(x, i[2]);
    and a(y, x, i[1]);
    or o1(s[0], y, i[3]);
    or o2(s[1], i[3], i[2]);
endmodule
