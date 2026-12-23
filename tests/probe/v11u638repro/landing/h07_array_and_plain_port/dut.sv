typedef logic [3:0] T;
module top #(parameter int N = 2)(input T [N-1:0] x, input T y, output logic o);
  assign o = x[0][0] ^ y[0];
endmodule
