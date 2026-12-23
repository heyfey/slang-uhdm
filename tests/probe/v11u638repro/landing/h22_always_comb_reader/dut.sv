typedef logic [3:0] T;
module top #(parameter int N = 2)(input T [N-1:0] x, output logic o);
  always_comb o = x[N-1][0];
endmodule
