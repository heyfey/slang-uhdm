package p;
  typedef enum logic [1:0] {E0, E1} e_t;
  parameter e_t EP = E1;
  typedef struct packed { e_t f; logic g; } s_t;
  parameter s_t A [2] = '{ '{f: EP, g: 1'b0}, '{f: E0, g: 1'b1} };
endpackage
module dut import p::*; (input logic i, output s_t o);
  assign o = A[i];
endmodule
