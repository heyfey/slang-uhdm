`define D 5
module m;
    reg clk;
    always
    begin
        #(`D) clk = ~clk;
    end
endmodule
