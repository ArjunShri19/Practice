`timescale 1ns / 1ps

module eq_comp_2bit(
                    input [1:0] a,b,
                    output eq);
    assign eq = (a==b);
endmodule
