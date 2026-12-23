package p;
  typedef logic [1:0] t;
endpackage
package q;
  import p::*;
  parameter int N = 4;
  typedef struct packed {
    logic [1:0] h;
    p::t
      [N-1:0] v;
  } s_t;
endpackage
module dut import q::*; (input logic [9:0] a, output s_t b);
  assign b = a;
endmodule
