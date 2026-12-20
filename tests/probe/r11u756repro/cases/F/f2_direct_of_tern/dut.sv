package p;
  typedef struct packed {
    integer unsigned a;
    integer unsigned b;
    integer unsigned c;
  } s_t;
  localparam s_t D = '{a: 1, b: 2, c: 3};
  localparam s_t O1 = '{a: 5, default: "inv"};
  localparam s_t B = '{a: (O1.a == "inv") ? D.a : O1.a, b: (O1.b == "inv") ? D.b : O1.b, c: D.c};
  localparam s_t O2 = '{c: 9, default: "inv"};
  localparam s_t X = '{a: B.a, b: B.b, c: B.c};
endpackage
module top;
  import p::*;
endmodule
