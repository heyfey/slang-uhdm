package p;
  typedef logic [2-1:0] v_t;
  typedef struct packed {v_t f; logic [7:0] a;} s_t;
endpackage
package q;
  import p::*;
  typedef logic [11:0] s_t;
endpackage
module dut(input q::s_t x, output logic y);
  assign y = x[0];
endmodule
