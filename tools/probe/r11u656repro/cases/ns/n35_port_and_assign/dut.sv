package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: '0};
endpackage
module child (input logic [31:0] i);
endmodule
module top (output logic [31:0] o);
  import p::*;
  child c (.i(P));
  assign o = P;
endmodule
