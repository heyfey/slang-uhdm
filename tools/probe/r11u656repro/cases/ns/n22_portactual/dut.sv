package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: 5};
endpackage
module child (input logic [31:0] i);
endmodule
module top;
  import p::*;
  child c (.i(P));
endmodule
