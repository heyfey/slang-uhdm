typedef logic [3:0] T;
module top #(parameter int N = 2)(input T [N:-N] x, output logic o);
  assign o = x[0][0];
endmodule
