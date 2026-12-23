package p;
  typedef struct packed {
    integer unsigned a;
    integer unsigned b;
    integer unsigned c;
  } s_t;
  localparam s_t D = '{a: 1, b: 2, c: 3};
  localparam s_t O = '{c: 5, default: "inv"};
  localparam s_t X = '{a: (O.a == "inv") ? D.b : O.a, b: D.b, c: D.c};
endpackage
module top;
  import p::*;
endmodule
