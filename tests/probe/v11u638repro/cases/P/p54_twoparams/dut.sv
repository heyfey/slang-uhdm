typedef logic [3:0] T;
module top #(parameter int N = 1, parameter int M = 1)(input T [N+M:0] x, output logic o);
  assign o = x[0][0];
endmodule
