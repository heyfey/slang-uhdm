package p;
  localparam W = $clog2(256);
endpackage
package q;
  import p::*;
  typedef logic [W-1:0] t;
  typedef logic [W:0] u;
endpackage
module a import q::*; (input t i, output u o);
  assign o = {1'b0, i};
endmodule
module top(input logic [7:0] i, output logic [8:0] o1, output logic [8:0] o2);
  a x1(.i(i), .o(o1));
  a x2(.i(i), .o(o2));
endmodule
