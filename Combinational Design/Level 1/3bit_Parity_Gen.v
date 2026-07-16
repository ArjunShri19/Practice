`timescale 1ns / 1ps
module Parity_Gen_3bit(
                        input x,
                        input y,
                        input z,
                        output p);

    and a1(y1, ~x, ~y, z);
    and a2(y2, ~x, y, ~z);
    and a3(y3, x, ~y, ~z);
    and a4(y4, x, y, z);
    
    or(p, y1, y2, y3, y4);
endmodule
