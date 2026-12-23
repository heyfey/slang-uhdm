module innerp #(parameter W = 2) (input logic [W-1:0] a, output logic y);
  assign y = ^a;
endmodule
module top(input logic [1:0] r, output logic y);
  innerp #(2) u({r[1], r[0]}, y);
endmodule
