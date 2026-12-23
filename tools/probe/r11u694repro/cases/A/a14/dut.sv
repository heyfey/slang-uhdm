package p;
  typedef enum logic [1:0] { A, B, C } e_t;
  parameter int W = 5;
  typedef struct packed { e_t k; logic [7:0] b; logic [4:0] w; } s_t;
  parameter s_t P [2] = '{'{k: B, b: 72, w: W}, '{k: C, b: 8'h1f, w: 5'd0}};
endpackage
module dut import p::*; (input logic i, output logic o);
  assign o = P[i].b[0];
endmodule
