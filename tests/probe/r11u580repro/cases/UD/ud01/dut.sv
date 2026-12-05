// § unitPortDimBind580 — grid cell d01
localparam int W = 3;
module top(input logic x [W], output logic p);
  assign p = x[0];
endmodule
