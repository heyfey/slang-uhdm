package q;
  parameter int W = 32;
endpackage
package p;
  import q::*;
  typedef logic [W-1:0] t;
endpackage
module top import p::*; (output logic [31:0] o);
  parameter t P = 32'hac533bf4;
  assign o = P;
endmodule
