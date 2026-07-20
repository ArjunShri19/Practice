`timescale 1ns / 1ps

module MUX_4to1(a, b, c, d, s0, s1, y);
    input a, b, c, d, s0, s1;
    output y;
    wire n0, n1, y1, y2, y3, y4;
    
    not n(n0, s0);
    not p(n1, s1);
    and a1(y1, a, n0, n1);
    and a2(y2, b, n1, s0);
    and a3(y3, c, s1, n0);
    and a4(y4, d, s0, s1);
    or o(y, y1, y2, y3, y4);
    
endmodule
