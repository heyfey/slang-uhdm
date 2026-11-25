parameter W = 5'd31 - 5'd24; parameter X = 4'd2 + 4'd1;
module c; logic [W:X] v; endmodule
module top; c u(); endmodule
