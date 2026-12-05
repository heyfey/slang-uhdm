// § unitPortDimBind580 control — a MODULE parameter, range form: dangling
module top #(parameter int W = 3) (input logic x [W-1:0], output logic p);
  assign p = x[0];
endmodule
