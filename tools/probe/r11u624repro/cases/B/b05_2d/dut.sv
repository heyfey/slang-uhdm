package p;
  typedef struct packed { logic [7:0] a; logic [3:0][7:0] w; logic [7:0] b; } s_t;
  parameter s_t P = '{a: '0, w: '0, b: 8'h3};
endpackage
module top import p::*; (output logic [1:0] o);
  assign o = P.w[0][1:0];
endmodule
