package p;
  typedef struct packed { logic [2-1:0] a; logic [3:0] b; } s_t;
endpackage
package q;
  import p::*;
  typedef struct packed { logic [3:0] z; } s_t;
endpackage
module dut(input q::s_t x, output logic y);
  assign y = x[0];
endmodule
