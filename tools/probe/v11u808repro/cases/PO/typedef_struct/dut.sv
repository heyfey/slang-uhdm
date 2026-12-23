package b;
  typedef struct packed { a::t_t f; logic g; } s_t;
  parameter s_t S = '0;
endpackage
package a;
  typedef logic [3:0] t_t;
endpackage
module top(output b::s_t o);
  assign o = b::S;
endmodule
