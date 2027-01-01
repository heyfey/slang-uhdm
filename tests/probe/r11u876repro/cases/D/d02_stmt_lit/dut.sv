`define D 5
module m;
    reg clk;
    always
    begin
        #5 clk = ~clk;
    end
endmodule
