module m #(parameter int W = 8) (output [W-1:0] z); assign z = 'h5; endmodule
module top(output [7:0] a, output [15:0] b, output [23:0] c); m #(8) u1 (.z(a)); m #(16) u2 (.z(b)); m #(24) u3 (.z(c)); endmodule
