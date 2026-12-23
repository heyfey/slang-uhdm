package p;
  typedef struct packed { logic [2-1:0] a; logic [3:0] b; } s_t;
endpackage
package q;
  import p::*;
  typedef logic [11:0] s_t;
endpackage
import p::*;
module dut(input q::s_t x, output logic y);
  s_t v;
  assign v = '0;
  assign y = x[0] ^ v.a[0];
endmodule
