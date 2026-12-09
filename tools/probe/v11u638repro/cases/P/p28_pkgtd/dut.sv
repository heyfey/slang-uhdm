package p; typedef logic [3:0] T; endpackage
module top #(parameter int N = 2)(input p::T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
