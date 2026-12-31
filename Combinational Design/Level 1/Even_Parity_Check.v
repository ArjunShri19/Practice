`timescale 1ns / 1ps
module Even_Parity_Check(
                            input a,b,c,p,
                            output err
    );

    assign err = (a^b)^(c^p);
endmodule
