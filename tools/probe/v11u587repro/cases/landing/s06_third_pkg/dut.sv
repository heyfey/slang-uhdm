package p;
  typedef union packed { logic [2-1:0] a; logic [1:0] b; } s_t;
endpackage
package q;
  import p::*;
  typedef logic [11:0] s_t;
endpackage
package r;
  import q::*;
  localparam s_t K = 12'd5;
endpackage
module dut(input q::s_t x, output logic y);
  assign y = x[0];
endmodule
