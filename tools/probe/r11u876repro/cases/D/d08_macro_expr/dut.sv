`define D (2+3)
module m;
    reg clk;
    always
    begin
        #`D clk = ~clk;
    end
endmodule
