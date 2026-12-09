typedef logic [3:0] T;
module top #(parameter int N = 2)(input T x [N-1:0], output logic o);
  assign o = x[0][0];
endmodule
