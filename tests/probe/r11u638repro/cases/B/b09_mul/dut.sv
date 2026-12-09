typedef logic [3:0] T;
module top #(parameter int N = 2)(input T [2*N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
