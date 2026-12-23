typedef logic [0:3] T;
module top #(parameter int N = 2, parameter int M = 3)(input T [N-1:0][M-1:0] x, output logic o);
  assign o = x[0][0][0];
endmodule
