package p;
  typedef struct packed {
    integer unsigned a;
    integer unsigned b;
    integer unsigned c;
  } s_t;
  localparam s_t D = '{a: 1, b: 2, c: 3};
  localparam s_t O = '{a: 5, b: 6, default: "inv"};
  localparam s_t X = '{a: (O.a == "inv") ? D.a : O.a, b: (O.b == "inv") ? D.b : O.b, c: D.c};
endpackage
module top;
  import p::*;
endmodule
