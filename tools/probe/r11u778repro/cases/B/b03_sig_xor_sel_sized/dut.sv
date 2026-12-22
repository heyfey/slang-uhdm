package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  parameter s_t P = '{a: 8'h1, b: 8'h3};
endpackage
module top import p::*; (input logic [3:0] i, output logic [3:0] o);
  assign o = P.b[3:0] ^ i;
endmodule
