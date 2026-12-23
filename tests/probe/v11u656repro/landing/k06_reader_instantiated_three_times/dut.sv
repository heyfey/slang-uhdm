package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: 32'd5};
endpackage
module rd(output logic [31:0] o);
  import p::*;
  assign o = P.a;
endmodule
module top(output logic [31:0] a, output logic [31:0] b, output logic [31:0] d);
  rd u1 (.o(a));
  rd u2 (.o(b));
  rd u3 (.o(d));
endmodule
