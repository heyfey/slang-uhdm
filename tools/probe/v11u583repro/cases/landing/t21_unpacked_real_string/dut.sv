package p;
  typedef struct { real a; string b; } u_t;
  localparam u_t D = '{a: 1.5, b: "hi"};
  localparam u_t C = '{a: D.a, b: D.b};
endpackage
module top; import p::*; real x; initial x = C.a; endmodule
