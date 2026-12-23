package r;
typedef logic [1:0] t;
endpackage
package p;
import r::t;
typedef struct packed { t [1:0] a; logic b; } s_t;
endpackage
module top(output logic [4:0] o);
  p::s_t s;
  assign o = s;
endmodule
