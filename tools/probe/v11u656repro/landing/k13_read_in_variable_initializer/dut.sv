package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: 32'd5};
endpackage
module top(output logic [31:0] o);
  import p::*;
  logic [31:0] v = P.a;
  assign o = v;
endmodule
