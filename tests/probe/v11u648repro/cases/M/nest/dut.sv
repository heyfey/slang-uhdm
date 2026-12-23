package p;
  typedef logic [1:0] t;
  typedef bit [1:0] bt;
  typedef enum logic [1:0] {A, B} e;
endpackage
package q;
  import p::*;
  parameter int W = 4;
  typedef struct packed {
    t [W-1:0] v;
  } i_t;
  typedef struct packed {
    logic [1:0] h;
    i_t m;
  } s_t;
endpackage
module dut import q::*; (input logic [15:0] a, output s_t b);
  assign b = a;
endmodule
