package p;
  typedef struct packed { logic [15:0] c; logic [15:0] d; } in_t;
  typedef struct packed { in_t b; logic [31:0] a; } s_t;
  parameter s_t P = '{b: '{c: 16'd1, d: 16'd2}, a: 32'd5};
endpackage
module top(output logic [15:0] o);
  import p::*;
  assign o = P.b.d;
endmodule
