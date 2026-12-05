// § unitPortDimBind580 — a module parameter SHADOWS the $unit one of the same name: the module's wins (dangling)
localparam int W = 3;
module top #(parameter int W = 2) (input logic x [W], output logic p);
  assign p = x[0];
endmodule
