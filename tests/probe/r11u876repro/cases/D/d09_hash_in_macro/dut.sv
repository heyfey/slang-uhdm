`define DLY #5
module m;
    reg clk;
    always
    begin
        `DLY clk = ~clk;
    end
endmodule
