package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  parameter s_t P = '{a: 8'h1, b: 8'h3};
endpackage
module m1 import p::*; (input logic [7:0] i, output logic [7:0] o);
  assign o = i ^ P.b;
endmodule
module top import p::*; (input logic [7:0] i, output logic [7:0] o, o2);
  m1 u(.i(i), .o(o));
  assign o2 = i ^ P.a;
endmodule
