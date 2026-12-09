package q; localparam int W = 4; endpackage
typedef logic [q::W-1:0] T;
module top(input T [1:0] x, output logic o);
  assign o = x[0][0];
endmodule
