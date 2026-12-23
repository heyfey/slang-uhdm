package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t P = '{a: 4'h1, b: 4'h2};
endpackage
module m1 (output logic [7:0] o); assign o = p::P; endmodule
module m2 (output logic [7:0] o); assign o = p::P.a; endmodule
module top (output logic [7:0] x, y); m1 u(.o(x)); m2 v(.o(y)); endmodule
