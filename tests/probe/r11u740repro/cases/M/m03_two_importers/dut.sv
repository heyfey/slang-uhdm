package p;
  parameter logic [4:0] D = 5'd3;
  parameter int U = 7;
  typedef enum logic [1:0] {E0, E1} e_t;
  parameter e_t EP = E1;
  typedef struct packed { logic [4:0] f; logic g; } s_t;
  parameter s_t A [2] = '{ '{f: D, g: 1'b0}, '{f: 5'd1, g: 1'b1} };
endpackage
module m1 import p::*; (input logic i, output s_t o);
  assign o = A[i];
endmodule
module m2 import p::*; (input logic i, output s_t o);
  assign o = A[i];
endmodule
module dut (input logic i, output p::s_t o1, o2);
  m1 u1(.i, .o(o1));
  m2 u2(.i, .o(o2));
endmodule
