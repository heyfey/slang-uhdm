package p;
  parameter int U = 7;
  typedef struct packed { logic [4:0] f; logic g; } s_t;
  parameter s_t A [2] = '{ '{f: U, g: 1'b0}, '{f: 5'd1, g: 1'b1} };
endpackage
module dut import p::*; (input logic i, output s_t o);
  assign o = A[i];
endmodule
