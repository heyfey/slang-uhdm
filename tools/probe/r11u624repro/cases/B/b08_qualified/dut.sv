package p;
  typedef struct packed { logic [7:0] a; logic [3:0][7:0] w; logic [7:0] b; } s_t;
  parameter s_t P = '{a: '0, w: '0, b: 8'h3};
endpackage
module top (output logic [3:0] o);
  assign o = {p::P.a[1:0], p::P.b[1:0]};
endmodule
