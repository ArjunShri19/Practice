`timescale 1ns / 1ps
module Even_Parity_Check_tb();
    reg a,b,c,p;
    wire err;
    integer i;
    Even_Parity_Check e1(a,b,c,p,err);
    
    initial
        begin
            $monitor($time, " : a = %b, b = %b, c = %b, p = %b, err = %b", a, b, c, p, err);
            for(i = 0; i<16; i = i+1)
                begin
                    {a,b,c,p} = i;
                    #10;
                end
        $finish;
        end
endmodule
