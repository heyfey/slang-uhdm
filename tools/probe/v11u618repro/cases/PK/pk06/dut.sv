package p;
  parameter W = 2 * 4;
endpackage
package q;
  import p::W;
  typedef struct packed { logic [W-1:0] a; logic [W/2-1:0] b; } s_t;
endpackage
module top import q::*; (input s_t i, output s_t o);
  assign o = i;
endmodule
