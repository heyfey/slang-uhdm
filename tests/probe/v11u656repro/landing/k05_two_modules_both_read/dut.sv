package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: 32'd5};
endpackage
module r1(output logic [31:0] o);
  import p::*;
  assign o = P.a;
endmodule
module r2(output logic [31:0] o);
  import p::*;
  assign o = P.a + 32'd1;
endmodule
module top(output logic [31:0] a, output logic [31:0] b);
  r1 u1 (.o(a));
  r2 u2 (.o(b));
endmodule
