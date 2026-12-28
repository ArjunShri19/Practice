`timescale 1ns / 1ps


module Decoder_2to4(
                    input [1:0] a,
                    input e,
                    output [3:0] y);

    and a1(y[0], e, ~a[1], ~a[0]);
    and a2(y[1], e, ~a[1], a[0]);
    and a3(y[2], e, a[1], ~a[0]);
    and a4(y[3], e, a[1], a[0]);

endmodule
