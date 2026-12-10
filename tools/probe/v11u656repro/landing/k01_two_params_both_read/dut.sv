package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: 32'd5};
  parameter s_t Q = '{a: 32'd9};
endpackage
module top(output logic [31:0] o, output logic [31:0] q);
  import p::*;
  assign o = P.a;
  assign q = Q.a;
endmodule
