package p;
  typedef union packed { logic [2-1:0] a; logic [1:0] b; } s_t;
  typedef union packed { logic [3-1:0] a; logic [2:0] b; } u_t;
endpackage
package q;
  import p::*;
  typedef logic [11:0] s_t;
endpackage
module dut(input q::s_t x, output logic y);
  assign y = x[0];
endmodule
