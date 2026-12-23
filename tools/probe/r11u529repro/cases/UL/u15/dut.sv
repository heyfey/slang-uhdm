module m #(parameter int W = 8) (output [W-1:0] z); assign z = 'h5; endmodule
module top(output [15:0] a, output [23:0] b); m #(16) u1 (.z(a)); m #(24) u2 (.z(b)); endmodule
