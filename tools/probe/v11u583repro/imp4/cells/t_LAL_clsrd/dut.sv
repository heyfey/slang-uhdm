package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef struct packed { int i; int j; int k; } flat_t;
  typedef flat_t alias_t;
  localparam alias_t O = '{i: 1, j: 2, k: 3};
  localparam cfg_t C = '{a: 5, b: O.k};
endpackage
module top; import p::*; int x;
  class K; localparam cfg_t L = '{a: 1, b: O.k}; int v = L.b; endclass
  initial begin K k = new; x = k.v; end
endmodule
