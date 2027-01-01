`define D 5
module m;
    reg clk, q;
    always @(posedge clk)
        q <= #`D clk;
endmodule
