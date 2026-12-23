package p;
  typedef struct packed { logic [2-1:0] a; logic [3:0] b; } s_t;
endpackage
package q;
  import p::*;
  parameter int s_t = 3;
  typedef logic [11:0] u_t;
endpackage
module dut(input q::u_t x, output logic y);
  assign y = x[0];
endmodule
