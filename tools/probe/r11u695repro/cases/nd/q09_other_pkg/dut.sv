package p;
  typedef logic [31:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
package q;
  p::sh_t qv;
endpackage
module top(input logic [63:0] r, output logic [63:0] o);
  assign o = q::qv;
endmodule
