module inner #(parameter W = 1) (output [W-1:0] o, input [W-1:0] i);
  assign o = i;
endmodule
module top;
  logic [1:0] a, b, y, z;
  inner #(2) u_a (y, a), u_b (z, b);
endmodule
