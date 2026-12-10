package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: 32'd5};
endpackage
module top(output logic o);
  import p::*;
  logic [P.a-1:0] v;
  assign o = v[0];
endmodule
