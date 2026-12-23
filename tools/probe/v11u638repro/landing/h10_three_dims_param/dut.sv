typedef logic [3:0] T;
module top #(parameter int N = 2)(input T [N-1:0][N:0][1:0] x, output logic o);
  assign o = x[0][0][0][0];
endmodule
