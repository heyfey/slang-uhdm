package p;
  typedef struct packed { logic a; logic [7:0] b; } r_t;
  typedef struct packed { logic [3:0] x; r_t r; } s_t;
  parameter s_t P = '{x: 4'h1, r: '{a: 1'b1, b: 8'h2}};
endpackage
module m1 import p::*; (output logic [3:0] o);
  assign o = P.x;
endmodule
module dut import p::*; (output logic [3:0] o, q);
  assign q = P.r.b[3:0];
  m1 u (.o(o));
endmodule
