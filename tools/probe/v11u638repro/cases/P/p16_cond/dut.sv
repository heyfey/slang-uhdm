typedef logic [3:0] T;
module top #(parameter int N = 4)(input T [N>2 ? N-1 : 0:0] x, output logic o);
  assign o = x[0][0];
endmodule
