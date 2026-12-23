parameter W = 5'd31 - 5'd24;
module d; logic [W:0] q; endmodule
module c; logic [W:0] v; d x(); endmodule
module top; c u(); endmodule
