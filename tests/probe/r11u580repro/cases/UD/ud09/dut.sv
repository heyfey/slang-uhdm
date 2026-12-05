// § unitPortDimBind580 — a $unit-sized output port of a child instantiated by a parent
localparam int W = 3;
module child(input logic a, output logic x [W]);
  for (genvar i = 0; i < W; i++) begin : g
    assign x[i] = a;
  end
endmodule
module top(input logic a, output logic p);
  logic y [W];
  child c(.a(a), .x(y));
  assign p = y[0];
endmodule
