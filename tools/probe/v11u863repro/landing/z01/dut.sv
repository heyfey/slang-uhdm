module top #(parameter W = 8, parameter D = 4) (input [W:0] a, output [0:W] b);
  logic [W:0] m [0:D];
  wire [D:0] x;
  bit [W:1] q [D];
  assign b = a;
  assign x = a[D:0];
endmodule
