package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef struct packed { int i; int j; int k; } flat_t;
  typedef flat_t alias_t;
  localparam alias_t O = '{i: 1, j: 2, k: 3};
  localparam cfg_t C = '{a: 5, b: O.k};
endpackage
interface ifc; import p::*; localparam cfg_t L = '{a: 1, b: O.k}; int x; initial x = L.a; endinterface
module top; ifc u(); endmodule
