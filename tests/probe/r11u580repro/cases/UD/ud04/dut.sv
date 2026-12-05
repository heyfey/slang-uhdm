// § unitPortDimBind580 — grid cell d04
localparam int W = 3;
module top(input logic [W-1:0] x, output logic p);
  assign p = x[0];
endmodule
