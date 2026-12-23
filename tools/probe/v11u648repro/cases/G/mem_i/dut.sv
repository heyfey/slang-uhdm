package p;
  typedef logic [1:0] t;
  typedef enum logic [1:0] {A, B} e;
endpackage
module child #(parameter int N = 2) ();
  logic [N-1:0] q;
endmodule
module dut import p::*; #(parameter int N = 4) (input logic [7:0] a, output logic [7:0] b);
  typedef struct packed { t [N-1:0] m; } s_t;
  s_t v;
  assign v = a;
  assign b = v;
  child c();
endmodule
