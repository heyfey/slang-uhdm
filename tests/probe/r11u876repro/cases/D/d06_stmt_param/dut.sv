`define D 5
module m;
    parameter P = 5;
    reg clk;
    always
    begin
        #P clk = ~clk;
    end
endmodule
