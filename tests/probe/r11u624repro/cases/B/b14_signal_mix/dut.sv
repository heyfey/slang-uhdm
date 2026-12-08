package p;
  typedef struct packed { logic [7:0] a; logic [3:0][7:0] w; logic [7:0] b; } s_t;
  parameter s_t P = '{a: '0, w: '0, b: 8'h3};
endpackage
module top import p::*; (input logic [3:0] i, output logic [3:0] o);
  assign o = P.a[3:0] ^ i;
endmodule
