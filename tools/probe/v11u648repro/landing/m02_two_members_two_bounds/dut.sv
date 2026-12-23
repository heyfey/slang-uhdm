package p;
  typedef logic [1:0] t;
  typedef enum logic [1:0] {A, B} e;
  typedef struct packed {logic [1:0] f;} s;
endpackage
package q;
  import p::*;
  parameter int N = 4;
  typedef struct packed {
    logic [1:0] h;
    t [N-1:0] v;
    t [N-3:0] w;
  } s_t;
endpackage
module dut import q::*; (input logic [9:0] a, output s_t b);
  assign b = a;
endmodule
