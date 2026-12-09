package r;
parameter int N = 4;
endpackage
package p;
typedef logic [3:0] t;
endpackage
module top(output logic [15:0] o);
  typedef struct packed { p::t [r::N-1:0] m; } s_t;
  s_t s;
  assign o = s;
endmodule
