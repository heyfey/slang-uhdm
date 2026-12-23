package p;
  typedef union packed { logic [2-1:0] a; logic [1:0] b; } s_t;
endpackage
package q;
  import p::*;
  import p::s_t;
endpackage
module dut(input p::s_t x, output logic y);
  assign y = x[0];
endmodule
