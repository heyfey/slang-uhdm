// § unitPortDimBind580 — grid cell d02
localparam int W = 3;
module top(input logic x [W], output logic p);
  logic y [W];
  assign y = x;
  assign p = y[0];
endmodule
