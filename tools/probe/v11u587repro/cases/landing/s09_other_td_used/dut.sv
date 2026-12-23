package p;
  typedef union packed { logic [2-1:0] a; logic [1:0] b; } s_t;
  typedef logic [4-1:0] n_t;
endpackage
package q;
  import p::*;
  typedef logic [11:0] s_t;
  localparam n_t N = 4'd3;
endpackage
module dut(input q::s_t x, output logic y);
  assign y = x[0];
endmodule
