`timescale 1ns / 1ps
module Half_Subtractor(
                        input a,
                        input b,
                        output diff,
                        output borrow);
                        wire c;

    not (c,a);
    xor x1(diff, a, b);
    and a1(borrow, c, b);
endmodule
