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
  localparam s_t X = '{a: (O2.a == "inv") ? B.a : O2.a, b: (O2.b == "inv") ? B.b : O2.b, c: (O2.c == "inv") ? B.c : O2.c};
endpackage
module top;
  import p::*;
endmodule
