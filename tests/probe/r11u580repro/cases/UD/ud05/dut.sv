// § unitPortDimBind580 control — a MODULE parameter sizes the port (size form): golden leaves the ref dangling
module top #(parameter int W = 3) (input logic x [W], output logic p);
  assign p = x[0];
endmodule
