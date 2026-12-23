package p;
  typedef struct packed {
    integer unsigned a;
    integer unsigned b;
    integer unsigned c;
  } s_t;
  localparam s_t D = '{a: 1, b: 2, c: 3};
  localparam s_t O = '{a: 5, default: "inv"};
  localparam s_t X = '{a: (O.a == "inv") ? D.a : O.a, b: D.b, c: D.c};
endpackage
package q;
  import p::*;
  localparam int Z = X.b;
endpackage
module top;
  import q::*;
  localparam int Y = Z;
endmodule
