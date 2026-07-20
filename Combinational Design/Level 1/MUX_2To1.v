`timescale 1ns / 1ps

module MUX_2To1(
                input a,
                input b,
                input s,
                output y);
                wire s1, m1, m2;

    not n1(s1,s);
    and a1(m1, a, s1);
    and a2(m2, b, s);
    or o1(y, m1, m2);
    
endmodule
