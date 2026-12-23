package p; parameter int K = 3; endpackage
import p::*;
typedef logic [3:0] T;
module top(input T [K-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
