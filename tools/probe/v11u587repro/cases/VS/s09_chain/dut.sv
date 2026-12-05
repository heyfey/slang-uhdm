package p;
  typedef struct packed { logic [2-1:0] a; logic [3:0] b; } s_t;
endpackage
package q;
  import p::*;
  typedef logic [11:0] s_t;
endpackage
package r;
  import q::*;
  typedef logic [3:0] s_t;
endpackage
module dut(input r::s_t x, input q::s_t z, output logic y);
  assign y = x[0] ^ z[0];
endmodule
