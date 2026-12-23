package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: 32'd5};
endpackage
module top #(parameter int W = 1) (output logic [31:0] o);
  import p::*;
  assign o = P.a + W;
endmodule
