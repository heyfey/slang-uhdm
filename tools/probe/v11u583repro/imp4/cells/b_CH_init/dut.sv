package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef struct packed { int i; int j; int k; } flat_t;
  localparam flat_t O0 = '{i: 1, j: 2, k: 3};
  localparam flat_t O = O0;
  localparam cfg_t C = '{a: 5, b: O.k};
endpackage
module top; import p::*; int x; initial x = C.a; endmodule
