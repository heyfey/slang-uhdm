package p;
  typedef struct packed {
    integer unsigned a;
    integer unsigned b;
    integer unsigned c;
  } s_t;
  localparam s_t D = '{a: 1, b: 2, c: 3};
  localparam s_t B = '{a: (D.b == 2) ? D.a : D.c, b: 4, c: 5};
  localparam s_t X = '{a: B.b, b: B.c, c: 7};
endpackage
module top;
  import p::*;
endmodule
