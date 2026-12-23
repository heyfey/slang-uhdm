module m (output [7:0] z); assign z = 'h5; endmodule
module top(output [7:0] a, output [7:0] b); m u1 (.z(a)); m u2 (.z(b)); endmodule
