package q; localparam int N = 2; endpackage
import q::*;
typedef logic [3:0] T;
module top(input T [N-1:0] x, output logic o);
  assign o = x[0][0];
endmodule
