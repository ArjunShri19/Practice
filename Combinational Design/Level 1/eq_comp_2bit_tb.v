`timescale 1ns / 1ps
module eq_comp_2bit_tb();
    reg [1:0] a,b;
    wire eq;
    integer i;
    eq_comp_2bit e1(a,b,eq);
    initial 
        begin
            for( i = 0; i<16; i = i + 1)
                begin
                    {a,b} = i;
                    #10;
                    if (eq !== (a == b))
                    $display("FAIL at %0t: a=%b b=%b eq=%b", $time, a, b, eq);
                end
        $finish;
        end
endmodule
