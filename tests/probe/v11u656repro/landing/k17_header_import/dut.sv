package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: 32'd5};
endpackage
module top import p::*; (output logic [31:0] o);
  assign o = P.a;
endmodule
