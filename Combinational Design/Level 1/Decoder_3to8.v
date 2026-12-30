`timescale 1ns / 1ps

module Decoder_3to8(
                    input [2:0] a,
                    input e,
                    output [7:0] y
    );
        and a1(y[0], e, ~a[2], ~a[1], ~a[0]);
        and a2(y[1], e, ~a[2], ~a[1], a[0]);
        and a3(y[2], e, ~a[2], a[1], ~a[0]);
        and a4(y[3], e, ~a[2], a[1], a[0]);
        and a5(y[4], e, a[2], ~a[1], ~a[0]);
        and a6(y[5], e, a[2], ~a[1], a[0]);
        and a7(y[6], e, a[2], a[1], ~a[0]);
        and a8(y[7], e, a[2], a[1], a[0]);
        
endmodule
