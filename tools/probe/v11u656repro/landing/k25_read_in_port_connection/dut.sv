package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: 32'd5};
endpackage
module sink(input logic [31:0] i);
endmodule
module top;
  import p::*;
  sink s (.i(P.a));
endmodule
