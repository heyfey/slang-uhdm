// § unitPortDimBind580 — range form `[W-1:0]` of a $unit-sized port unpacked dim: binds
localparam int W = 3;
module top(input logic x [W-1:0], output logic p);
  assign p = x[0];
endmodule
