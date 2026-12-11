module top(input logic [1:0] a, output logic y);
  bit [3:0] m [4];
  int n [2];
  assign y = ^m[a];
endmodule
