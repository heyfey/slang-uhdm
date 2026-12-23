typedef logic [3:0] T;
module top #(parameter int N = 4, parameter int M = 1)(input T [N-1:M+1] x, output logic o);
  assign o = x[2][0];
endmodule
