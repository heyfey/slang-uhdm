package p;
  typedef struct packed { logic [31:0] a; logic [7:0] b; } s_t;
  parameter s_t P = '{a: 32'd5, b: 8'd3};
endpackage
module top(output logic [7:0] o);
  import p::*;
  assign o = P.b;
endmodule
