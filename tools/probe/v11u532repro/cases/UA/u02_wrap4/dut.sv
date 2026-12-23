parameter W = 4'd15 + 4'd1;
module c; logic [W+1:W] v; logic [W:0] q; endmodule
module top; c u(); endmodule
