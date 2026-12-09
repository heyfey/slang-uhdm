typedef logic [3:0] T;
typedef logic [1:0] U;
module top #(parameter int N = 2)(input T [N-1:0] x, input U [N-1:0] y, output logic o);
  assign o = x[0][0] ^ y[0][0];
endmodule
